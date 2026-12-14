extends SceneTree

const BALANCE := preload("res://Games/OpenPitEmpire/OpenPitEmpireBalance.gd")
const PLANET_DATA := preload("res://Games/OpenPitEmpire/OpenPitEmpirePlanetData.gd")

func _init() -> void:
    call_deferred("_run")

func _run() -> void:
    var rng := RandomNumberGenerator.new()
    rng.seed = 8172026
    var planet := PLANET_DATA.new()
    planet.generate_sync(5, {}, BALANCE, rng)
    var failures: Array[String] = []
    var block_count := planet.get_total_blocks()
    if block_count < 180000 or block_count > 205000:
        failures.append("Expected 180k-205k blocks, got %d" % block_count)
    if planet.has_block(Vector2i.ZERO):
        failures.append("Cell Zero must be empty")
    var expected_zones := [PLANET_DATA.Zone.PROXY, PLANET_DATA.Zone.CIPHER, PLANET_DATA.Zone.GHOST, PLANET_DATA.Zone.ROOT]
    var sample_radii := [42, 96, 162, 222]
    for idx in range(sample_radii.size()):
        var sample := Vector2i(sample_radii[idx], 0)
        if PLANET_DATA.get_zone(sample) != expected_zones[idx]:
            failures.append("Wrong ring at radius %d" % sample_radii[idx])
    if planet.cores.size() != PLANET_DATA.CORE_CONFIGS.size():
        failures.append("Not all wardens were placed")
    var stats := BALANCE.build_runtime_stats({
        "cargo_racks": 1,
        "rapid_cycle": 1,
        "survey_drone": 1,
        "shock_bits": 1,
        "breach_drones": 1,
    })
    if int(stats.get("ball_count", 0)) < 2:
        failures.append("Ball Rack did not add a ball")
    if float(stats.get("ball_speed", 0.0)) <= BALANCE.BASE_BALL_SPEED:
        failures.append("Kinetic Bearings did not increase ball speed")
    if float(stats.get("splitter_ball_chance", 0.0)) <= 0.0 or float(stats.get("poison_ball_chance", 0.0)) <= 0.0 or float(stats.get("pierce_ball_chance", 0.0)) <= 0.0:
        failures.append("Special-ball upgrade chances are missing")
    if failures.is_empty():
        print("[EscapePrisonSmoke] PASS blocks=%d wardens=%d balls=%d splitter=%.3f poison=%.3f pierce=%.3f" % [
            block_count,
            planet.cores.size(),
            int(stats.get("ball_count", 0)),
            float(stats.get("splitter_ball_chance", 0.0)),
            float(stats.get("poison_ball_chance", 0.0)),
            float(stats.get("pierce_ball_chance", 0.0)),
        ])
        quit(0)
        return
    for failure in failures:
        push_error("[EscapePrisonSmoke] %s" % failure)
    quit(1)
