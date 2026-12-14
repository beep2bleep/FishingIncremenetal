extends SceneTree

var failures: Array[String] = []
var events: Array[Dictionary] = []

class ReadyOwner extends Node:
    func _ready() -> void:
        load("res://Games/OpenPitEmpire/DataBreachTelemetry.gd").ensure(self).enter_stage("menu")

func _initialize() -> void:
    call_deferred("_run")

func _check(condition: bool, message: String) -> void:
    if not condition:
        failures.append(message)

func _run() -> void:
    var util := root.get_node("Util")
    util.set_active_game_id(util.ACTIVE_GAME_OPEN_PIT)
    var owner_node := ReadyOwner.new()
    root.add_child(owner_node)
    var script := load("res://Games/OpenPitEmpire/DataBreachTelemetry.gd")
    var telemetry: Node = script.ensure(owner_node)
    _check(telemetry.get_parent() == root, "Creating telemetry from scene _ready must attach it to the root")
    telemetry.event_observed.connect(func(event_id: String, fields: Dictionary): events.append({"id": event_id, "fields": fields}))
    _check(script.ensure(owner_node) == telemetry, "Telemetry must survive scene changes as a singleton")
    telemetry.enter_stage("run", {"flight": 1})
    telemetry.milestone("first_block_mined")
    telemetry.milestone("first_block_mined")
    _check(events.size() == 2, "Repeated mining must emit only one first-block milestone")
    _check(events[1]["fields"]["flight"] == 1, "Run context must accompany milestones")
    owner_node.free()
    _check(is_instance_valid(telemetry), "Freeing a scene must preserve the telemetry session")
    telemetry.enter_stage("summary", {"reason": "timeout"})
    paused = true
    telemetry._process(60.0)
    paused = false
    _check(events.back()["id"] == "data_breach:heartbeat", "Heartbeats must run while paused")
    _check(events.back()["fields"]["stage"] == "summary", "Heartbeat must retain the last observed stage")
    _check(not events.back()["fields"].has("flight"), "Old stage context must not leak into a new stage")
    var main_script := load("res://Games/OpenPitEmpire/Scenes/OpenPitEmpireMain.gd")
    var ship_script := load("res://Games/OpenPitEmpire/Scenes/OpenPitEmpireShipRenderer.gd")
    var menu_script := load("res://Games/OpenPitEmpire/Menus/OpenPitEmpireMainMenu.gd")
    _check(main_script != null and ship_script != null and menu_script != null, "Changed gameplay scripts must compile")
    if failures.is_empty():
        print("DATA_BREACH_TELEMETRY_SMOKE_PASS: singleton, stage context, milestone deduplication, paused heartbeat, script compilation")
    else:
        for message in failures:
            push_error(message)
    quit(0 if failures.is_empty() else 1)
