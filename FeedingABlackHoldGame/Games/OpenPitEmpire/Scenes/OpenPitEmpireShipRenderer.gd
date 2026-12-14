extends Node2D
class_name OpenPitEmpireShipRenderer

var scene_ref: OpenPitEmpireMain
var _last_visual_rotation := INF
var _last_barriers_left := -1
var _last_barrier_hit_number_pulse := -1.0
var _last_drone_count := -1
var _last_mining_drone_count := -1
var _last_trail_count := -1
var _last_attack_visible := false
var _last_mega_active := false
var _last_overdrive_active := false
var _last_invuln_active := false
var _last_extraction_progress := -1.0
var _last_extraction_visible := false
var _last_render_detail_mode := -1
var _last_fuel_ratio := -1.0
var _last_cargo_ratio := -1.0
var _last_power_ratio := -1.0
var _last_power_pulse := -1.0
var _last_power_active := false
var _last_forward_guide_active := false
var _last_forward_guide_range := -1.0
var _last_forward_guide_alpha_mult := -1.0
var _last_attack_range := -1.0
var _last_pickup_range := -1.0
var _last_auto_pickup := false

const SOFT_ARC_LOAD_LIMIT := 12
const HARD_ARC_LOAD_LIMIT := 20
const MAX_SOFT_ELECTRIC_ARCS_DRAWN := 8
const MAX_HARD_ELECTRIC_ARCS_DRAWN := 4
const MAX_SOFT_CHAIN_ARCS_DRAWN := 8
const MAX_HARD_CHAIN_ARCS_DRAWN := 4
var SHIP_POINTS: PackedVector2Array = PackedVector2Array([
    Vector2(-3.0, 15.0),
    Vector2(-3.0, 0.0),
    Vector2(-9.0, 0.0),
    Vector2(-9.0, -3.0),
    Vector2(-7.5, -3.0),
    Vector2(-7.5, -6.0),
    Vector2(-6.0, -6.0),
    Vector2(-6.0, -9.0),
    Vector2(-4.5, -9.0),
    Vector2(-4.5, -12.0),
    Vector2(-3.0, -12.0),
    Vector2(-3.0, -15.0),
    Vector2(-1.5, -15.0),
    Vector2(-1.5, -18.0),
    Vector2(3.0, -18.0),
    Vector2(1.5, -15.0),
    Vector2(3.0, -15.0),
    Vector2(3.0, -12.0),
    Vector2(4.5, -12.0),
    Vector2(4.5, -9.0),
    Vector2(6.0, -9.0),
    Vector2(6.0, -6.0),
    Vector2(7.5, -6.0),
    Vector2(7.5, -3.0),
    Vector2(9.0, -3.0),
    Vector2(9.0, 0.0),
    Vector2(3.0, 0.0),
    Vector2(3.0, 15.0),
])

func _process(_delta: float) -> void:
    if scene_ref == null:
        return
    var attack_visible := scene_ref.attack_visible_timer > 0.0 and scene_ref.last_attack_target != Vector2.ZERO
    var mega_active := scene_ref.mega_timer > 0.0
    var overdrive_active := scene_ref.overdrive_timer > 0.0
    var invuln_active := scene_ref.shield_invuln_timer > 0.0
    var extraction_progress := scene_ref.get_return_zone_progress()
    var extraction_visible := _is_extraction_zone_visible()
    var render_detail_mode := int(scene_ref.render_detail_mode)
    var drones_active := not scene_ref.drone_positions.is_empty() or not scene_ref.drone_beams.is_empty() or not scene_ref.drone_missiles.is_empty() or not scene_ref.drone_mines.is_empty() or not scene_ref.mining_drone_states.is_empty() or not scene_ref.mining_drone_beams.is_empty()
    var trail_active := not scene_ref.ship_trail.is_empty()
    var arcs_active := not scene_ref.electric_arcs.is_empty() or not scene_ref.chain_arcs.is_empty()
    var seismic_active := not scene_ref.seismic_charge_bursts.is_empty() or not scene_ref.seismic_charge_tracers.is_empty()
    var forward_attack_active := not scene_ref.forward_attack_lines.is_empty()
    var side_projectiles_active := not scene_ref.side_projectiles.is_empty()
    var side_attackers_active := not scene_ref.side_attackers.is_empty()
    var fuel_ratio := clampf(scene_ref.time_left / maxf(float(scene_ref.runtime_stats.get("run_time", 30.0)), 0.001), 0.0, 1.0)
    var cargo_ratio := float(scene_ref.cargo_units) / maxf(float(scene_ref.runtime_stats.get("cargo_capacity", 15)), 1.0)
    var power_ratio := scene_ref._get_power_ratio()
    var power_pulse := clampf(scene_ref.power_ring_overcharge, 0.0, 1.0)
    var power_active := scene_ref._is_power_active()
    var forward_guide_active := scene_ref.should_draw_forward_shot_guide()
    var forward_guide_range := scene_ref.get_forward_shot_range()
    var forward_guide_alpha_mult := scene_ref.get_forward_shot_guide_alpha_mult()
    var attack_range := scene_ref._get_effective_attack_radius()
    var pickup_range := scene_ref._get_effective_pickup_radius()
    var auto_pickup := bool(scene_ref.runtime_stats.get("instant_collect", false))
    var needs_redraw := false
    var render_rotation := scene_ref.get_ship_render_rotation()
    if render_rotation != _last_visual_rotation:
        _last_visual_rotation = render_rotation
        needs_redraw = true
    if int(scene_ref.barriers_left) != _last_barriers_left:
        _last_barriers_left = int(scene_ref.barriers_left)
        needs_redraw = true
    var barrier_hit_number_pulse := clampf(scene_ref.barrier_hit_number_pulse_timer / maxf(scene_ref.BARRIER_HIT_NUMBER_PULSE_TIME, 0.001), 0.0, 1.0)
    if absf(barrier_hit_number_pulse - _last_barrier_hit_number_pulse) > 0.02:
        _last_barrier_hit_number_pulse = barrier_hit_number_pulse
        needs_redraw = true
    if scene_ref.drone_positions.size() != _last_drone_count:
        _last_drone_count = scene_ref.drone_positions.size()
        needs_redraw = true
    if scene_ref.mining_drone_states.size() != _last_mining_drone_count:
        _last_mining_drone_count = scene_ref.mining_drone_states.size()
        needs_redraw = true
    if scene_ref.ship_trail.size() != _last_trail_count:
        _last_trail_count = scene_ref.ship_trail.size()
        needs_redraw = true
    if attack_visible != _last_attack_visible:
        _last_attack_visible = attack_visible
        needs_redraw = true
    if mega_active != _last_mega_active:
        _last_mega_active = mega_active
        needs_redraw = true
    if overdrive_active != _last_overdrive_active:
        _last_overdrive_active = overdrive_active
        needs_redraw = true
    if invuln_active != _last_invuln_active:
        _last_invuln_active = invuln_active
        needs_redraw = true
    if absf(extraction_progress - _last_extraction_progress) > 0.001:
        _last_extraction_progress = extraction_progress
        needs_redraw = true
    if extraction_visible != _last_extraction_visible:
        _last_extraction_visible = extraction_visible
        needs_redraw = true
    if render_detail_mode != _last_render_detail_mode:
        _last_render_detail_mode = render_detail_mode
        needs_redraw = true
    if absf(fuel_ratio - _last_fuel_ratio) > 0.003:
        _last_fuel_ratio = fuel_ratio
        needs_redraw = true
    if absf(cargo_ratio - _last_cargo_ratio) > 0.003:
        _last_cargo_ratio = cargo_ratio
        needs_redraw = true
    if absf(power_ratio - _last_power_ratio) > 0.003:
        _last_power_ratio = power_ratio
        needs_redraw = true
    if absf(power_pulse - _last_power_pulse) > 0.02:
        _last_power_pulse = power_pulse
        needs_redraw = true
    if power_active != _last_power_active:
        _last_power_active = power_active
        needs_redraw = true
    if forward_guide_active != _last_forward_guide_active:
        _last_forward_guide_active = forward_guide_active
        needs_redraw = true
    if absf(forward_guide_range - _last_forward_guide_range) > 0.5:
        _last_forward_guide_range = forward_guide_range
        needs_redraw = true
    if absf(forward_guide_alpha_mult - _last_forward_guide_alpha_mult) > 0.01:
        _last_forward_guide_alpha_mult = forward_guide_alpha_mult
        needs_redraw = true
    if absf(attack_range - _last_attack_range) > 0.5:
        _last_attack_range = attack_range
        needs_redraw = true
    if absf(pickup_range - _last_pickup_range) > 0.5:
        _last_pickup_range = pickup_range
        needs_redraw = true
    if auto_pickup != _last_auto_pickup:
        _last_auto_pickup = auto_pickup
        needs_redraw = true
    if attack_visible or mega_active or overdrive_active or invuln_active or drones_active or trail_active or arcs_active or seismic_active or forward_attack_active or side_projectiles_active or side_attackers_active or forward_guide_active or barrier_hit_number_pulse > 0.0 or extraction_progress > 0.0 or extraction_visible:
        needs_redraw = true
    if needs_redraw:
        queue_redraw()

func _draw() -> void:
    if scene_ref == null:
        return
    var perf_start_us := scene_ref.perf_probe_begin()
    var vp := scene_ref.get_visual_power()
    var ship_line: Color = _get_base_ship_color()
    var ship_fill := Color(0.02, 0.04, 0.06, 1.0)
    var fuel_ratio := clampf(scene_ref.time_left / maxf(float(scene_ref.runtime_stats.get("run_time", 30.0)), 0.001), 0.0, 1.0)
    if fuel_ratio <= 0.5:
        var low_fuel_t := 1.0 - clampf(fuel_ratio / 0.5, 0.0, 1.0)
        var flash_speed := lerpf(4.0, 14.0, low_fuel_t)
        var flash_mix := 0.35 + 0.65 * (0.5 + 0.5 * sin(scene_ref.ship_glow_phase * flash_speed))
        var fuel_warning := Color(1.0, 0.12, 0.08, 1.0)
        ship_line = ship_line.lerp(fuel_warning, clampf(low_fuel_t * flash_mix, 0.0, 1.0))
        ship_fill = ship_fill.lerp(Color(0.14, 0.02, 0.02, 1.0), clampf(low_fuel_t * 0.55, 0.0, 0.55))
    if scene_ref.shield_invuln_timer > 0.0:
        var blink_phase := sin((1.0 - scene_ref.shield_invuln_timer / maxf(scene_ref.SHIELD_HIT_INVULN_TIME, 0.001)) * TAU * 10.0)
        var blink_alpha := 0.25 if blink_phase > 0.0 else 1.0
        ship_line.a = blink_alpha
        ship_fill.a = blink_alpha

    if int(scene_ref.barriers_left) > 0:
        var barrier_alpha := 0.26
        draw_arc(Vector2.ZERO, scene_ref.SHIP_RADIUS + 6.0, 0.0, TAU, 32, Color(0.3, 1.5, 2.0, barrier_alpha), 2.0)

    if fuel_ratio <= 0.5:
        var fuel_alert_t := 1.0 - clampf(fuel_ratio / 0.5, 0.0, 1.0)
        var alert_speed := lerpf(4.0, 14.0, fuel_alert_t)
        var alert_pulse := 0.5 + 0.5 * sin(scene_ref.ship_glow_phase * alert_speed)
        draw_circle(Vector2.ZERO, 28.0, Color(1.2, 0.08, 0.06, 0.1 + fuel_alert_t * (0.08 + alert_pulse * 0.18)))

    _draw_range_indicators()
    _draw_forward_shot_guide()
    _draw_ship_trail(ship_line)
    _draw_extraction_zone()
    _draw_surface_exit_pointer()
    var rings_start_us := scene_ref.perf_probe_begin()
    _draw_power_rings(vp)
    scene_ref.perf_probe_end("ship_draw_rings", rings_start_us)

    draw_set_transform(Vector2.ZERO, scene_ref.get_ship_render_rotation())
    _draw_escape_paddle(ship_line)
    draw_colored_polygon(SHIP_POINTS, ship_fill)
    for idx in range(SHIP_POINTS.size()):
        draw_line(SHIP_POINTS[idx], SHIP_POINTS[(idx + 1) % SHIP_POINTS.size()], ship_line, 2.0)
    draw_line(Vector2(0.0, -12.0), Vector2(0.0, 9.0), ship_line, 2.0)
    draw_rect(Rect2(Vector2(-1.0, 4.0), Vector2(2.0, 7.0)), ship_line, false, 2.0)
    draw_set_transform(Vector2.ZERO, 0.0)
    _draw_barrier_count_number()

    if scene_ref.mega_timer > 0.0:
        _draw_mega_laser()
    if scene_ref.attack_visible_timer > 0.0 and scene_ref.last_attack_target != Vector2.ZERO:
        _draw_normal_laser(vp)
    _draw_forward_attack_lines(vp)

    _draw_electric_arcs(vp)
    _draw_chain_arcs(vp)
    _draw_seismic_charge_tracers()
    _draw_seismic_charge_bursts()
    var drones_start_us := scene_ref.perf_probe_begin()
    _draw_drones(vp)
    scene_ref.perf_probe_end("ship_draw_drones", drones_start_us)
    _draw_side_attackers()
    _draw_side_projectiles()
    scene_ref.perf_probe_end("ship_draw", perf_start_us)

func _draw_escape_paddle(ship_line: Color) -> void:
    var center_y: float = -scene_ref.ESCAPE_PADDLE_DISTANCE
    var half_width: float = scene_ref.ESCAPE_PADDLE_HALF_WIDTH
    var depth: float = scene_ref.ESCAPE_PADDLE_DEPTH
    var paddle_rect := Rect2(Vector2(-half_width, center_y - depth * 0.5), Vector2(half_width * 2.0, depth))
    var pulse := 0.5 + 0.5 * sin(scene_ref.ship_glow_phase * 6.0)
    draw_rect(paddle_rect.grow(5.0), Color(0.12, 0.9, 1.25, 0.08 + pulse * 0.05), true)
    draw_rect(paddle_rect, Color(0.025, 0.12, 0.18, 1.0), true)
    draw_rect(paddle_rect, Color(0.34, 1.45, 1.9, 0.96), false, 2.5)
    draw_line(Vector2(-half_width + 5.0, center_y - 1.0), Vector2(half_width - 5.0, center_y - 1.0), Color(0.82, 1.8, 2.2, 0.9), 2.0)
    draw_circle(Vector2(-half_width, center_y), depth * 0.6, Color(0.34, 1.45, 1.9, 0.9))
    draw_circle(Vector2(half_width, center_y), depth * 0.6, Color(0.34, 1.45, 1.9, 0.9))
    draw_line(Vector2(-10.0, -15.0), Vector2(-24.0, center_y + depth * 0.5), Color(ship_line.r, ship_line.g, ship_line.b, 0.82), 2.0)
    draw_line(Vector2(10.0, -15.0), Vector2(24.0, center_y + depth * 0.5), Color(ship_line.r, ship_line.g, ship_line.b, 0.82), 2.0)

func _draw_barrier_count_number() -> void:
    var barrier_text := str(scene_ref.barriers_left)
    if scene_ref.editor_debug_unlimited_barrier:
        barrier_text = "INF"
    var pulse_ratio := clampf(scene_ref.barrier_hit_number_pulse_timer / maxf(scene_ref.BARRIER_HIT_NUMBER_PULSE_TIME, 0.001), 0.0, 1.0)
    var pulse := sin((1.0 - pulse_ratio) * PI)
    var font_size := int(round(12.0 + 8.0 * pulse))
    var base_color := Color(0.72, 1.0, 1.0, 0.96)
    var hit_color := Color(1.0, 0.12, 0.08, 1.0)
    var color := base_color.lerp(hit_color, pulse)
    var outline_color := Color(0.02, 0.04, 0.06, 0.82)
    var font: Font = ThemeDB.fallback_font
    var text_size := font.get_string_size(barrier_text, HORIZONTAL_ALIGNMENT_LEFT, -1.0, font_size)
    var pos := Vector2(-text_size.x * 0.5, -scene_ref.SHIP_RADIUS - 8.0)
    draw_string(font, pos + Vector2(1.0, 1.0), barrier_text, HORIZONTAL_ALIGNMENT_LEFT, -1.0, font_size, outline_color)
    draw_string(font, pos, barrier_text, HORIZONTAL_ALIGNMENT_LEFT, -1.0, font_size, color)

func _draw_extraction_zone() -> void:
    if not _is_extraction_zone_visible():
        return
    var local_spawn := scene_ref.active_return_zone_position - scene_ref.ship_pos
    var extraction_progress := scene_ref.get_return_zone_progress()
    var zone_radius: float = scene_ref.active_return_zone_radius
    var extraction_ring_radius := zone_radius + 18.0
    draw_circle(local_spawn, zone_radius, Color(0.22, 0.9, 0.45, 0.18))
    draw_arc(local_spawn, zone_radius, 0.0, TAU, 48, Color(0.45, 1.8, 0.8, 1.0), 5.0)
    draw_circle(local_spawn, maxf(18.0, zone_radius * 0.16), Color(0.8, 2.4, 1.2, 0.78))
    draw_arc(local_spawn, extraction_ring_radius, -PI * 0.5, TAU - PI * 0.5, 48, Color(0.2, 0.55, 0.3, 0.45), 10.0)
    if extraction_progress > 0.0:
        draw_arc(
            local_spawn,
            extraction_ring_radius,
            -PI * 0.5,
            -PI * 0.5 + TAU * extraction_progress,
            48,
            Color(0.7, 2.4, 1.1, 1.0),
            12.0
        )

func _draw_surface_exit_pointer() -> void:
    if scene_ref.extracting or scene_ref.planet_radius_cells <= 0:
        return
    var outward := scene_ref.ship_pos - scene_ref.planet_center
    if outward.length_squared() <= 0.001:
        outward = scene_ref._get_forward_direction()
    outward = outward.normalized()
    var side := outward.orthogonal()
    var anchor := outward * 105.0
    var pulse := 0.5 + 0.5 * sin(scene_ref.ship_glow_phase * 4.0)
    var color := Color(0.45, 1.8, 0.82, 0.72 + pulse * 0.2)
    draw_line(outward * 54.0, outward * 92.0, Color(color.r, color.g, color.b, 0.42), 2.0)
    for offset in [0.0, 11.0]:
        var chevron_center: Vector2 = anchor + outward * float(offset)
        draw_line(chevron_center - outward * 9.0 + side * 8.0, chevron_center, color, 3.0)
        draw_line(chevron_center - outward * 9.0 - side * 8.0, chevron_center, color, 3.0)
    var remaining_cells := maxi(0, int(ceil((float(scene_ref.planet_radius_cells) * scene_ref.BLOCK_SIZE - scene_ref.ship_pos.length()) / scene_ref.BLOCK_SIZE)))
    var label := "SURFACE EXIT  %d CELLS" % remaining_cells
    var label_pos := anchor + side * 14.0 - outward * 5.0
    draw_string(ThemeDB.fallback_font, label_pos, label, HORIZONTAL_ALIGNMENT_LEFT, -1.0, 12, Color(0.62, 2.0, 0.98, 0.94))

func _is_extraction_zone_visible() -> bool:
    return scene_ref.should_render_extraction_zone()

func _draw_range_indicators() -> void:
    var attack_range := scene_ref._get_effective_attack_radius()
    if attack_range > 0.0:
        draw_arc(Vector2.ZERO, attack_range, 0.0, TAU, 96, Color(0.08, 0.08, 0.09, 0.55), 2.0)
    if bool(scene_ref.runtime_stats.get("instant_collect", false)):
        return
    var pickup_range := scene_ref._get_effective_pickup_radius()
    if pickup_range > 0.0:
        draw_arc(Vector2.ZERO, pickup_range, 0.0, TAU, 96, Color(0.18, 0.19, 0.2, 0.45), 1.5)

func _draw_forward_shot_guide() -> void:
    if not scene_ref.should_draw_forward_shot_guide():
        return
    var forward := scene_ref._get_forward_direction()
    if forward.length_squared() <= 0.001:
        return
    var start_dist := scene_ref.SHIP_RADIUS + 10.0
    var start := forward * start_dist
    var end := scene_ref.get_forward_shot_guide_end_world() - scene_ref.ship_pos
    if end.length() < start_dist + 12.0:
        end = forward * (start_dist + 12.0)
    var side := forward.orthogonal()
    var pulse := 0.5 + 0.5 * sin(scene_ref.ship_glow_phase * 3.0)
    var alpha_mult := scene_ref.get_forward_shot_guide_alpha_mult()
    var guide_line := Color(0.86, 0.88, 0.9, (0.26 + pulse * 0.1) * alpha_mult)
    var guide_core := Color(0.96, 0.98, 1.0, (0.56 + pulse * 0.18) * alpha_mult)
    draw_line(start, end, Color(0.9, 0.92, 0.94, (0.09 + pulse * 0.04) * alpha_mult), 8.0)
    draw_line(start, end, guide_line, 3.0)
    draw_line(start, end, guide_core, 1.2)
    draw_line(end - side * 7.0, end + side * 7.0, Color(0.96, 0.98, 1.0, (0.38 + pulse * 0.18) * alpha_mult), 1.4)

func _draw_normal_laser(vp: float) -> void:
    var local_target := scene_ref.last_attack_target - scene_ref.ship_pos
    var glow_width := lerpf(8.0, 14.0, vp)
    var beam_width := lerpf(1.5, 2.5, vp)
    if scene_ref.last_attack_is_crit:
        draw_line(Vector2.ZERO, local_target, Color(1.5, 1.5, 0.2, 0.35), glow_width * 1.2)
        draw_line(Vector2.ZERO, local_target, Color(2.0, 2.0, 0.4, 1.0), beam_width * 1.6)
    elif scene_ref.last_attack_is_charged:
        draw_line(Vector2.ZERO, local_target, Color(2.0, 1.0, 0.1, 0.4), glow_width * 1.2)
        draw_line(Vector2.ZERO, local_target, Color(2.5, 1.5, 0.2, 1.0), maxf(beam_width * 1.8, 4.0))
    else:
        var line_color := Color(3.0, 2.5, 2.0, 1.0) if scene_ref.overdrive_timer > 0.0 else Color(2.0, 0.7, 0.2, 1.0)
        var glow_color := Color(2.0, 1.5, 1.0, 0.4) if scene_ref.overdrive_timer > 0.0 else Color(1.5, 0.5, 0.15, 0.3)
        draw_line(Vector2.ZERO, local_target, glow_color, glow_width)
        draw_line(Vector2.ZERO, local_target, line_color, beam_width)
    for other_target in scene_ref.multi_targets:
        var local_other := other_target - scene_ref.ship_pos
        draw_line(Vector2.ZERO, local_other, Color(1.5, 0.5, 0.15, 0.22), glow_width * 0.8)
        draw_line(Vector2.ZERO, local_other, Color(2.0, 0.7, 0.2, 0.9), beam_width * 0.8)

func _draw_mega_laser() -> void:
    var beam_end := scene_ref.mega_beam_end - scene_ref.ship_pos
    draw_arc(Vector2.ZERO, 18.0, 0.0, TAU, 32, Color(2.5, 1.2, 0.3, 0.35), 3.0)
    draw_line(Vector2.ZERO, beam_end, Color(2.0, 0.8, 0.2, 0.35), 20.0)
    draw_line(Vector2.ZERO, beam_end, Color(2.5, 1.2, 0.3, 1.0), 5.0)
    draw_line(Vector2.ZERO, beam_end, Color(3.0, 2.0, 1.0, 0.8), 2.0)

func _draw_forward_attack_lines(vp: float) -> void:
    for line_variant in scene_ref.forward_attack_lines:
        var line: Dictionary = line_variant
        var duration := maxf(float(line.get("duration", scene_ref.FORWARD_ATTACK_LINE_DURATION)), 0.001)
        var alpha := clampf(float(line.get("timer", 0.0)) / duration, 0.0, 1.0)
        var local_from := Vector2(line.get("from", scene_ref.ship_pos)) - scene_ref.ship_pos
        var local_to := Vector2(line.get("to", scene_ref.ship_pos)) - scene_ref.ship_pos
        var heavy := bool(line.get("heavy", false))
        var glow_width := 12.0 + vp * 5.0 if heavy else 8.0 + vp * 3.0
        var core_width := 3.2 + vp * 1.0 if heavy else 2.0 + vp * 0.7
        draw_line(local_from, local_to, Color(2.0, 0.75, 0.18, alpha * 0.28), glow_width)
        draw_line(local_from, local_to, Color(2.5, 1.15, 0.28, alpha), core_width)
        draw_line(local_from, local_to, Color(3.0, 2.0, 0.9, alpha * 0.85), maxf(1.0, core_width * 0.45))

func _draw_ship_trail(ship_line: Color) -> void:
    for trail in scene_ref.ship_trail:
        var local_pos := Vector2(trail.get("pos", Vector2.ZERO)) - scene_ref.ship_pos
        var alpha := clampf(float(trail.get("alpha", 0.0)), 0.0, 0.6)
        if alpha <= 0.0:
            continue
        var rot := float(trail.get("rot", 0.0))
        var age := float(trail.get("age", 0.0))
        var cycle := clampf(age * 0.55, 0.0, 1.0)
        var trail_color := _get_base_ship_color().lerp(Color.from_hsv(fposmod(0.55 + cycle * 0.45, 1.0), 0.7, 1.0), clampf(cycle, 0.0, 1.0))
        var ghost_points := PackedVector2Array()
        ghost_points.resize(SHIP_POINTS.size())
        for point_idx in range(SHIP_POINTS.size()):
            ghost_points[point_idx] = SHIP_POINTS[point_idx].rotated(rot) + local_pos
        for idx in range(ghost_points.size()):
            draw_line(
                ghost_points[idx],
                ghost_points[(idx + 1) % ghost_points.size()],
                Color(trail_color.r, trail_color.g, trail_color.b, alpha),
                1.5
            )
        draw_circle(local_pos, 8.0, Color(trail_color.r, trail_color.g, trail_color.b, alpha * 0.25))

func _draw_power_rings(vp: float) -> void:
    var max_time := maxf(float(scene_ref.runtime_stats.get("run_time", 30.0)), 0.001)
    var fuel_ratio := clampf(scene_ref.time_left / max_time, 0.0, 1.0)
    var cargo_ratio := float(scene_ref.cargo_units) / maxf(float(scene_ref.runtime_stats.get("cargo_capacity", 15)), 1.0)
    var power_ratio := scene_ref._get_power_ratio()
    var power_pulse := clampf(scene_ref.power_ring_overcharge, 0.0, 1.0)
    var power_color := _get_power_color()
    var fuel_color := Color(0.96, 0.98, 1.0, 0.9)
    if fuel_ratio <= 0.5:
        var low_fuel_t := 1.0 - clampf(fuel_ratio / 0.5, 0.0, 1.0)
        var flash_speed := lerpf(4.0, 14.0, low_fuel_t)
        var flash_mix := 0.4 + 0.6 * (0.5 + 0.5 * sin(scene_ref.ship_glow_phase * flash_speed))
        fuel_color = fuel_color.lerp(Color(1.0, 0.18, 0.12, 1.0), clampf(low_fuel_t * flash_mix, 0.0, 1.0))
    _draw_resource_ring(20.0, fuel_ratio, fuel_color, 0.18 + vp * 0.04, true)
    var cargo_color := Color(0.3, 1.0, 0.72, 0.92)
    var cargo_overfill := maxf(0.0, cargo_ratio - 1.0)
    if cargo_overfill > 0.0:
        var overfill_pulse := 0.5 + 0.5 * sin(scene_ref.ship_glow_phase * 5.0)
        cargo_color = cargo_color.lerp(Color(0.72, 1.0, 0.88, 1.0), minf(0.5, cargo_overfill * 1.6) * (0.6 + overfill_pulse * 0.4))
    _draw_resource_ring(26.0, cargo_ratio, cargo_color, 0.14 + vp * 0.04, false)
    if cargo_overfill > 0.0:
        var overflow_radius := 28.5 + sin(scene_ref.ship_glow_phase * 4.5) * 0.8
        draw_arc(Vector2.ZERO, overflow_radius, 0.0, TAU, 28, Color(cargo_color.r, cargo_color.g, cargo_color.b, 0.22 + minf(0.18, cargo_overfill * 0.2)), 1.4)
    var bar_width := 24.0 + power_pulse * 4.0
    var bar_height := 3.5 + power_pulse * 1.2
    var bar_pos := Vector2(-bar_width * 0.5, 21.0)
    draw_rect(Rect2(bar_pos, Vector2(bar_width, bar_height)), Color(power_color.r * 0.25, power_color.g * 0.25, power_color.b * 0.25, 0.35), true)
    draw_rect(Rect2(bar_pos, Vector2(bar_width, bar_height)), Color(power_color.r, power_color.g, power_color.b, 0.7 + power_pulse * 0.15), false, 1.1)
    if power_ratio > 0.0:
        draw_rect(Rect2(bar_pos, Vector2(bar_width * power_ratio, bar_height)), Color(power_color.r, power_color.g, power_color.b, 0.92), true)
    if scene_ref._is_power_ready():
        var pulse_width := bar_width + 4.0 + sin(scene_ref.ship_glow_phase * 8.0) * 2.0
        var pulse_pos := Vector2(-pulse_width * 0.5, 19.5)
        draw_rect(Rect2(pulse_pos, Vector2(pulse_width, bar_height + 3.0)), Color(power_color.r, power_color.g, power_color.b, 0.35 + power_pulse * 0.18), false, 1.2)

func _draw_resource_ring(radius: float, ratio: float, color: Color, glow_alpha: float, drain_mode: bool) -> void:
    var clamped_ratio := clampf(ratio, 0.0, 1.0)
    draw_arc(Vector2.ZERO, radius, -PI * 0.5, TAU - PI * 0.5, 36, Color(color.r, color.g, color.b, 0.14), 2.4)
    if clamped_ratio <= 0.0:
        return
    var filled_ratio := clamped_ratio if not drain_mode else clamped_ratio
    draw_arc(Vector2.ZERO, radius, -PI * 0.5, -PI * 0.5 + TAU * filled_ratio, 36, Color(color.r, color.g, color.b, glow_alpha), 4.4)
    draw_arc(Vector2.ZERO, radius, -PI * 0.5, -PI * 0.5 + TAU * filled_ratio, 36, color, 2.1)

func _get_base_ship_color() -> Color:
    return Color(0.98, 0.99, 1.0, 1.0)

func _get_power_color() -> Color:
    var pulse := 0.5 + 0.5 * sin(scene_ref.ship_glow_phase * 6.5)
    return Color(1.0, 0.45 + pulse * 0.15, 0.1 + pulse * 0.05, 1.0)

func _draw_electric_arcs(vp: float) -> void:
    var arc_count := scene_ref.electric_arcs.size()
    var max_draw := arc_count
    var segments := 4
    if arc_count >= HARD_ARC_LOAD_LIMIT:
        max_draw = mini(arc_count, MAX_HARD_ELECTRIC_ARCS_DRAWN)
        segments = 2
    elif arc_count >= SOFT_ARC_LOAD_LIMIT:
        max_draw = mini(arc_count, MAX_SOFT_ELECTRIC_ARCS_DRAWN)
        segments = 3
    for arc_idx in range(max_draw):
        var arc: Dictionary = scene_ref.electric_arcs[arc_idx]
        var alpha := clampf(float(arc.get("timer", 0.0)) / scene_ref.ARC_DURATION, 0.0, 1.0)
        var local_from := Vector2(arc.get("from", Vector2.ZERO)) - scene_ref.ship_pos
        var local_to := Vector2(arc.get("to", Vector2.ZERO)) - scene_ref.ship_pos
        var perp := (local_to - local_from).orthogonal().normalized()
        var prev := local_from
        for seg in range(segments):
            var t_seg := float(seg + 1) / float(segments)
            var next_pt := local_from.lerp(local_to, t_seg)
            if seg < segments - 1:
                next_pt += perp * sin(scene_ref.ship_glow_phase * 20.0 + seg * 3.7) * (5.0 + vp * 8.0)
            draw_line(prev, next_pt, Color(0.1, 2.2, 0.7, alpha * 0.25), 6.0 + vp * 4.0)
            draw_line(prev, next_pt, Color(0.3, 2.8, 1.0, alpha), 1.5 + vp)
            prev = next_pt

func _draw_chain_arcs(vp: float) -> void:
    var arc_count := scene_ref.chain_arcs.size()
    var max_draw := arc_count
    var segments := 5
    if arc_count >= HARD_ARC_LOAD_LIMIT:
        max_draw = mini(arc_count, MAX_HARD_CHAIN_ARCS_DRAWN)
        segments = 3
    elif arc_count >= SOFT_ARC_LOAD_LIMIT:
        max_draw = mini(arc_count, MAX_SOFT_CHAIN_ARCS_DRAWN)
        segments = 4
    for arc_idx in range(max_draw):
        var arc: Dictionary = scene_ref.chain_arcs[arc_idx]
        var alpha := clampf(float(arc.get("timer", 0.0)) / scene_ref.CHAIN_ARC_DURATION, 0.0, 1.0)
        var local_from := Vector2(arc.get("from", Vector2.ZERO)) - scene_ref.ship_pos
        var local_to := Vector2(arc.get("to", Vector2.ZERO)) - scene_ref.ship_pos
        var perp := (local_to - local_from).orthogonal().normalized()
        var prev := local_from
        for seg in range(segments):
            var t_seg := float(seg + 1) / float(segments)
            var next_pt := local_from.lerp(local_to, t_seg)
            if seg < segments - 1:
                next_pt += perp * sin(scene_ref.ship_glow_phase * 18.0 + seg * 4.3 + alpha * 8.0) * (6.0 + vp * 10.0)
            draw_line(prev, next_pt, Color(0.7, 0.5, 2.0, alpha * 0.3), 5.0 + vp * 5.0)
            draw_line(prev, next_pt, Color(1.0, 0.8, 2.5, alpha), 1.5 + vp)
            prev = next_pt

func _draw_drones(vp: float) -> void:
    _draw_mining_drones(vp)
    for idx in range(scene_ref.drone_positions.size()):
        var drone_pos := scene_ref.drone_positions[idx]
        var local := drone_pos - scene_ref.ship_pos
        var glow_alpha := 0.08 + (sin(scene_ref.ship_glow_phase * 1.7 + float(idx) * 1.8) + 1.0) * 0.04
        draw_circle(local, 7.5, Color(1.0, 0.88, 0.22, glow_alpha))
        draw_circle(local, 3.2, Color(1.0, 0.84, 0.16, 0.98))
        draw_circle(local + Vector2(1.0, -1.0), 1.1, Color(1.0, 0.97, 0.55, 1.0))
    for beam in scene_ref.drone_beams:
        var alpha := clampf(float(beam.get("timer", 0.0)) / scene_ref.DRONE_BEAM_DURATION, 0.0, 1.0)
        draw_line(
            Vector2(beam.get("from", Vector2.ZERO)) - scene_ref.ship_pos,
            Vector2(beam.get("to", Vector2.ZERO)) - scene_ref.ship_pos,
            Color(1.0, 0.85, 0.2, alpha * 0.3),
            6.0 + vp * 3.0
        )
        draw_line(
            Vector2(beam.get("from", Vector2.ZERO)) - scene_ref.ship_pos,
            Vector2(beam.get("to", Vector2.ZERO)) - scene_ref.ship_pos,
            Color(1.0, 0.92, 0.3, alpha),
            1.4 + vp * 0.6
        )
    for missile_variant in scene_ref.drone_missiles:
        var missile: Dictionary = missile_variant
        var local_missile := Vector2(missile.get("position", Vector2.ZERO)) - scene_ref.ship_pos
        var vel := Vector2(missile.get("velocity", Vector2.ZERO))
        draw_circle(local_missile, 8.0, Color(1.0, 0.35, 0.14, 0.12))
        if vel.length() > 0.01:
            var trail := vel.normalized()
            draw_line(local_missile, local_missile - trail * 16.0, Color(1.0, 0.58, 0.22, 0.92), 2.4)
            draw_line(local_missile, local_missile - trail * 8.0 + trail.orthogonal() * 3.0, Color(1.0, 0.86, 0.34, 0.85), 1.4)
            draw_line(local_missile, local_missile - trail * 8.0 - trail.orthogonal() * 3.0, Color(1.0, 0.86, 0.34, 0.85), 1.4)
        draw_circle(local_missile, 3.2, Color(1.0, 0.9, 0.55, 1.0))
    for mine_variant in scene_ref.drone_mines:
        var mine: Dictionary = mine_variant
        var local_mine := Vector2(mine.get("position", Vector2.ZERO)) - scene_ref.ship_pos
        var blink := 0.5 + 0.5 * sin(float(mine.get("blink", 0.0)))
        draw_circle(local_mine, 12.0, Color(1.0, 0.18, 0.12, 0.1 + blink * 0.08))
        draw_circle(local_mine, 7.0, Color(0.18, 0.03, 0.03, 0.96))
        draw_arc(local_mine, 8.0, 0.0, TAU, 18, Color(1.0, 0.42 + blink * 0.3, 0.24, 0.95), 2.0)
        draw_circle(local_mine, 2.0, Color(1.0, 0.92, 0.7, 0.8 + blink * 0.2))

func _draw_mining_drones(vp: float) -> void:
    for beam in scene_ref.mining_drone_beams:
        var alpha := clampf(float(beam.get("timer", 0.0)) / scene_ref.DRONE_BEAM_DURATION, 0.0, 1.0)
        var beam_level := clampi(int(beam.get("frenzy_level", 0)), 0, 4)
        var beam_color := Color(0.65, 2.0, 1.25, 1.0)
        if beam_level == 1:
            beam_color = Color(1.0, 1.9, 0.45, 1.0)
        elif beam_level == 2:
            beam_color = Color(1.0, 0.92, 0.22, 1.0)
        elif beam_level == 3:
            beam_color = Color(1.0, 0.45, 0.18, 1.0)
        elif beam_level >= 4:
            beam_color = Color(0.86, 0.28, 1.0, 1.0)
        draw_line(
            Vector2(beam.get("from", Vector2.ZERO)) - scene_ref.ship_pos,
            Vector2(beam.get("to", Vector2.ZERO)) - scene_ref.ship_pos,
            Color(beam_color.r, beam_color.g, beam_color.b, alpha * 0.26),
            5.0 + vp * 2.0
        )
        draw_line(
            Vector2(beam.get("from", Vector2.ZERO)) - scene_ref.ship_pos,
            Vector2(beam.get("to", Vector2.ZERO)) - scene_ref.ship_pos,
            Color(beam_color.r, beam_color.g, beam_color.b, alpha),
            1.2 + vp * 0.45
        )
    var cargo_capacity := maxf(float(scene_ref._get_mining_drone_cargo_capacity()), 1.0)
    var visible_half_extents := scene_ref.get_viewport_rect().size * 0.5 / maxf(scene_ref.camera.zoom.x if scene_ref.camera != null else 1.0, 0.001)
    for idx in range(scene_ref.mining_drone_states.size()):
        var drone: Dictionary = scene_ref.mining_drone_states[idx]
        var local := Vector2(drone.get("position", scene_ref.spawn_position)) - scene_ref.ship_pos
        var velocity := Vector2(drone.get("velocity", Vector2.ZERO))
        var rotation := velocity.angle() + PI * 0.5 if velocity.length() > 1.0 else scene_ref.get_ship_render_rotation()
        var cargo_ratio := clampf(float(drone.get("cargo_units", 0)) / cargo_capacity, 0.0, 1.0)
        var pulse := 0.5 + 0.5 * sin(scene_ref.ship_glow_phase * 2.2 + float(idx) * 1.6)
        var glow_color := scene_ref.get_mining_drone_visual_color(drone)
        var line_color := glow_color.lightened(0.12)
        line_color.a = 0.95
        var inside_view := absf(local.x) <= visible_half_extents.x - 18.0 and absf(local.y) <= visible_half_extents.y - 18.0
        if not inside_view and local.length_squared() > 1.0:
            var edge := local
            var scale := minf(
                (visible_half_extents.x - 22.0) / maxf(absf(edge.x), 1.0),
                (visible_half_extents.y - 22.0) / maxf(absf(edge.y), 1.0)
            )
            edge *= clampf(scale, 0.0, 1.0)
            draw_arc(edge, 11.0 + pulse * 2.0, 0.0, TAU, 18, Color(glow_color.r, glow_color.g, glow_color.b, 0.75), 2.2)
            draw_line(edge, edge + local.normalized() * 9.0, Color(glow_color.r, glow_color.g, glow_color.b, 0.9), 2.0)
        draw_circle(local, 24.0, Color(glow_color.r, glow_color.g, glow_color.b, 0.10 + pulse * 0.08))
        draw_arc(local, 21.0 + pulse * 2.0, 0.0, TAU, 24, Color(glow_color.r, glow_color.g, glow_color.b, 0.45), 2.0)
        draw_set_transform(local, rotation, Vector2(0.5, 0.5))
        draw_colored_polygon(SHIP_POINTS, Color(0.018, 0.05, 0.052, 0.98))
        for point_idx in range(SHIP_POINTS.size()):
            draw_line(SHIP_POINTS[point_idx], SHIP_POINTS[(point_idx + 1) % SHIP_POINTS.size()], line_color, 2.6)
        draw_line(Vector2(0.0, -12.0), Vector2(0.0, 9.0), line_color, 2.2)
        draw_rect(Rect2(Vector2(-1.0, 4.0), Vector2(2.0, 7.0)), line_color, false, 2.2)
        if cargo_ratio > 0.0:
            draw_arc(Vector2.ZERO, 26.0, -PI * 0.5, -PI * 0.5 + TAU * cargo_ratio, 24, Color(0.8, 2.2, 1.25, 0.85), 4.0)
        draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)

func _draw_seismic_charge_tracers() -> void:
    for tracer_variant in scene_ref.seismic_charge_tracers:
        var tracer: Dictionary = tracer_variant
        var duration := maxf(float(tracer.get("duration", scene_ref.SEISMIC_CHARGE_TRAVEL_DURATION)), 0.001)
        var timer := clampf(float(tracer.get("timer", 0.0)), 0.0, duration)
        var progress := 1.0 - timer / duration
        var from_local := Vector2(tracer.get("from", scene_ref.ship_pos)) - scene_ref.ship_pos
        var to_local := Vector2(tracer.get("to", scene_ref.ship_pos)) - scene_ref.ship_pos
        var head := from_local.lerp(to_local, progress)
        var tail := from_local.lerp(to_local, maxf(0.0, progress - 0.34))
        var alpha := sin(progress * PI)
        var powered := bool(tracer.get("power_active", false))
        var glow_color := Color(1.0, 0.58, 0.14, alpha * 0.34) if powered else Color(0.88, 0.94, 1.0, alpha * 0.26)
        var core_color := Color(1.0, 0.9, 0.42, alpha) if powered else Color(0.92, 0.98, 1.0, alpha)
        draw_line(from_local, head, Color(glow_color.r, glow_color.g, glow_color.b, glow_color.a * 0.35), 8.0 if powered else 5.0)
        draw_line(tail, head, glow_color, 4.0 if powered else 3.0)
        draw_line(tail, head, core_color, 1.8 if powered else 1.2)
        draw_circle(head, 4.0 if powered else 2.8, core_color)

func _draw_seismic_charge_bursts() -> void:
    for burst_variant in scene_ref.seismic_charge_bursts:
        var burst: Dictionary = burst_variant
        var duration := scene_ref.ARC_DURATION if bool(burst.get("packet_burst", false)) else scene_ref.SEISMIC_CHARGE_VISUAL_DURATION
        var life_ratio := clampf(float(burst.get("timer", 0.0)) / duration, 0.0, 1.0)
        var local := Vector2(burst.get("position", Vector2.ZERO)) - scene_ref.ship_pos
        var radius := float(burst.get("radius", 32.0)) * (1.0 + (1.0 - life_ratio) * 0.45)
        if bool(burst.get("packet_burst", false)):
            draw_circle(local, radius, Color(0.1, 1.8, 0.55, 0.04 + (1.0 - life_ratio) * 0.05))
            draw_arc(local, radius * 0.68, 0.0, TAU, 18, Color(0.25, 2.4, 0.8, 0.72 * life_ratio), 2.0)
            draw_arc(local, radius * 0.34, 0.0, TAU, 12, Color(0.75, 1.0, 0.82, 0.86 * life_ratio), 1.6)
            continue
        if bool(burst.get("rage_tracer", false)):
            var elapsed := scene_ref.SEISMIC_CHARGE_VISUAL_DURATION - float(burst.get("timer", 0.0))
            if elapsed <= scene_ref.SEISMIC_CHARGE_TRACER_DURATION:
                var tracer_alpha := 0.85 * (1.0 - clampf(elapsed / maxf(scene_ref.SEISMIC_CHARGE_TRACER_DURATION, 0.001), 0.0, 1.0))
                draw_line(Vector2.ZERO, local, Color(0.95, 0.97, 1.0, tracer_alpha * 0.28), 3.0)
                draw_line(Vector2.ZERO, local, Color(0.9, 0.93, 0.96, tracer_alpha), 1.65)
        draw_circle(local, radius, Color(1.0, 0.5, 0.12, 0.05 + (1.0 - life_ratio) * 0.05))
        draw_arc(local, radius * 0.75, 0.0, TAU, 24, Color(1.0, 0.76, 0.28, 0.75 * life_ratio), 2.0)
        draw_arc(local, radius * 0.42, 0.0, TAU, 18, Color(1.0, 0.92, 0.56, 0.9 * life_ratio), 2.4)

func _draw_side_projectiles() -> void:
    for projectile_variant in scene_ref.side_projectiles:
        var projectile: Dictionary = projectile_variant
        var local := Vector2(projectile.get("position", Vector2.ZERO)) - scene_ref.ship_pos
        var vel := Vector2(projectile.get("velocity", Vector2.ZERO))
        draw_circle(local, 7.0, Color(1.0, 0.25, 0.15, 0.14))
        if vel.length() > 0.01:
            draw_line(local, local - vel.normalized() * 14.0, Color(1.0, 0.55, 0.2, 0.95), 2.0)
        draw_circle(local, 3.0, Color(1.0, 0.82, 0.42, 1.0))

func _draw_side_attackers() -> void:
    for attacker_variant in scene_ref.side_attackers:
        var attacker: Dictionary = attacker_variant
        var local := Vector2(attacker.get("position", Vector2.ZERO)) - scene_ref.ship_pos
        var side: float = float(attacker.get("side", -1))
        draw_circle(local, 18.0, Color(1.0, 0.18, 0.15, 0.08))
        draw_circle(local, 10.5, Color(0.22, 0.03, 0.03, 0.95))
        draw_arc(local, 11.5, PI * 0.1, PI * 1.9, 24, Color(1.0, 0.28, 0.22, 0.95), 2.2)
        draw_line(local + Vector2(-4.0, -2.0), local + Vector2(4.0, -2.0), Color(1.0, 0.86, 0.52, 0.95), 1.6)
        draw_line(local, local + Vector2(side * 14.0, 0.0), Color(1.0, 0.42, 0.2, 0.8), 2.0)
        draw_line(local + Vector2(0.0, 7.0), local + Vector2(side * 10.0, 12.0), Color(1.0, 0.28, 0.18, 0.8), 1.4)
