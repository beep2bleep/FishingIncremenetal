extends Node

signal event_observed(event_id: String, fields: Dictionary)

# Scene-independent funnel: heartbeats preserve the last observed stage even
# when the OS kills the game without delivering a quit notification.
const NODE_NAME := "DataBreachTelemetry"
const HEARTBEAT_SECONDS := 60.0
var stage := "menu"
var elapsed := 0.0
var started_msec := Time.get_ticks_msec()
var heartbeat_elapsed := 0.0
var milestones: Dictionary = {}
var context: Dictionary = {}

static func ensure(owner_node: Node) -> Node:
    var root := owner_node.get_tree().root
    var existing := root.get_node_or_null(NODE_NAME)
    if existing != null:
        return existing
    var instance := load("res://Games/OpenPitEmpire/DataBreachTelemetry.gd").new() as Node
    instance.name = NODE_NAME
    root.add_child(instance)
    return instance

func _ready() -> void:
    process_mode = Node.PROCESS_MODE_ALWAYS
    record("session_start")

func _process(delta: float) -> void:
    if not Util.is_open_pit_game_active():
        return
    elapsed += delta
    heartbeat_elapsed += delta
    if heartbeat_elapsed >= HEARTBEAT_SECONDS:
        heartbeat_elapsed = 0.0
        record("heartbeat")

func enter_stage(next_stage: String, fields: Dictionary = {}) -> void:
    stage = next_stage
    context = fields.duplicate()
    record("stage:" + next_stage)

func milestone(event_name: String, fields: Dictionary = {}) -> void:
    if milestones.has(event_name):
        return
    milestones[event_name] = true
    record(event_name, fields)

func record(event_name: String, fields: Dictionary = {}) -> void:
    var payload := context.duplicate()
    payload.merge(fields, true)
    payload["stage"] = stage
    payload["session_seconds"] = int((Time.get_ticks_msec() - started_msec) / 1000)
    payload["active_seconds"] = int(elapsed)
    payload["demo_build"] = bool(ProjectSettings.get_setting("global/Demo", false))
    payload["funnel_version"] = 1
    event_observed.emit("data_breach:" + event_name, payload)
    # Test/editor sessions must not contaminate demo retention measurements.
    if OS.has_feature("editor") or DisplayServer.get_name() == "headless":
        return
    GameAnalytics.track_design_event("data_breach:" + event_name, null, payload)
