extends SceneTree

const Progress = preload("res://Games/RowDivers/RowDiversProgress.gd")
var checks := 0
var failures := 0

func _initialize() -> void:
	call_deferred("run")

func check(ok: bool, message: String) -> void:
	checks += 1
	if not ok:
		failures += 1
		push_error(message)

func run() -> void:
	if not OS.get_user_data_dir().ends_with("RailwayFuryControllerQA"):
		quit(2)
		return
	root.get_node("SteamHandler").steam_enabled = false
	root.get_node("GameAnalytics")._enabled = false
	root.get_node("GameAnalytics")._pending.clear()
	root.get_node("Util").set_active_game_id("rowdivers")
	ProjectSettings.set_setting("railway_fury/debug/enable_speed_cheats", false)
	Progress.free_aim_mode = true
	Progress.active_data_cache = Progress.fresh()
	Progress.cache_profile_path = Progress.progress_path()
	check(Progress.entry_scene_path().ends_with("RowDiversBattleScene.tscn"), "Fresh profile skips upgrades")
	check(root.get_node("Util").get_direct_launch_scene_path() == Progress.entry_scene_path(), "Direct launch uses first-play routing")
	Progress.active_data_cache.achievements.FirstDive = true
	check(Progress.entry_scene_path() == "res://UpgradeScreen.tscn", "Started or abandoned first run returns to upgrades")
	Progress.active_data_cache.achievements.clear()
	Progress.active_data_cache.runs = 1
	check(Progress.entry_scene_path() == "res://UpgradeScreen.tscn", "Existing run history retains upgrades")
	var battle = load("res://Games/RowDivers/Tools/FirstPlayPacingProbe.gd").new()
	battle.persist_results = false
	battle.data = Progress.fresh()
	var enemy := Node3D.new()
	enemy.position = battle.player_position + Vector3(0, 0, -100)
	battle.enemies.append({"hp": 10.0, "node": enemy})
	battle._physics_process(1.0 / 60.0)
	check(battle.simulated_steps == 3, "Empty stretch advances at 3x")
	check(is_equal_approx(battle.data.gameplay_seconds, 3.0 / 60.0), "Track clock follows accelerated simulation")
	battle.simulated_steps = 0
	enemy.position = battle.player_position + Vector3(1, 0, -1)
	battle._physics_process(1.0 / 60.0)
	check(battle.simulated_steps == 1, "Enemy in range restores 1x regardless of aim")
	enemy.position = battle.player_position + Vector3(0, 0, -100)
	battle.simulated_steps = 0
	battle.enter_range_on_step = 1
	battle._physics_process(1.0 / 60.0)
	check(battle.simulated_steps == 1, "Enemy entering range cancels remaining fast steps")
	battle.enter_range_on_step = 0
	battle.simulated_steps = 0
	battle.enemies[0].hp = 0
	battle._physics_process(1.0 / 60.0)
	check(battle.simulated_steps == 3, "Dead enemies do not block fast-forward")
	battle.simulated_steps = 0
	battle.suspended = true
	battle._physics_process(1.0 / 60.0)
	check(battle.simulated_steps == 0 and not battle._between_enemies(), "Pause stops fast-forward")
	battle.suspended = false
	battle.ended = true
	check(not battle._between_enemies(), "Results stop fast-forward")
	battle.free()
	enemy.free()
	# Exercise the actual battle step as well as the deterministic transition probe.
	Progress.active_data_cache = Progress.fresh()
	Progress.active_data_cache.controls_seen = true
	Progress.cache_profile_path = Progress.progress_path()
	var live = load("res://Games/RowDivers/Scenes/RowDiversBattleScene.gd").new()
	live.persist_results = false
	root.add_child(live)
	live.set_physics_process(false)
	for foe in live.enemies: foe.node.position.z = -1000
	live._physics_process(1.0 / 60.0)
	check(is_equal_approx(live.elapsed, 3.0 / 60.0), "Real battle advances an empty stretch at 3x")
	live.enemies[0].node.position = live.player_position + Vector3(1, 0, -2)
	live.enemies[0].hp = 100000
	var before: float = live.elapsed
	live._physics_process(1.0 / 60.0)
	check(is_equal_approx(live.elapsed - before, 1.0 / 60.0), "Real battle returns to normal combat speed")
	live.free()
	var launcher = load("res://Core/Boot/GameLauncher.tscn").instantiate()
	check(launcher.has_method("_on_row_divers_button_pressed"), "Launcher compiles with first-play routing")
	launcher.free()
	print("FIRST PLAY PACING: %d checks; %d failures" % [checks, failures])
	quit(0 if failures == 0 else 1)
