extends Node2D
class_name EscapeBallRenderer

var scene_ref

func _process(_delta: float) -> void:
    if scene_ref != null and (not scene_ref.escape_balls.is_empty() or not scene_ref.ball_hit_fx.is_empty()):
        queue_redraw()

func _draw() -> void:
    if scene_ref == null:
        return
    for fx_variant in scene_ref.ball_hit_fx:
        var fx: Dictionary = fx_variant
        var life := clampf(float(fx.get("timer", 0.0)) / 0.18, 0.0, 1.0)
        var color: Color = fx.get("color", Color.WHITE)
        var radius := lerpf(8.0, 25.0, 1.0 - life)
        draw_arc(Vector2(fx.get("position", Vector2.ZERO)), radius, 0.0, TAU, 20, Color(color.r, color.g, color.b, life * 0.9), 3.0)
    for ball_variant in scene_ref.escape_balls:
        var ball: Dictionary = ball_variant
        var pos := Vector2(ball.get("position", Vector2.ZERO))
        var velocity := Vector2(ball.get("velocity", Vector2.UP))
        var ball_type := str(ball.get("type", "normal"))
        var color := _color_for_type(ball_type)
        var pulse := 0.5 + 0.5 * sin(scene_ref.ship_glow_phase * 10.0 + float(ball.get("id", 0)))
        var radius: float = float(scene_ref.ESCAPE_BALL_RADIUS) + (2.0 * pulse if ball_type != "normal" else 0.0)
        if velocity.length_squared() > 1.0:
            var tail := velocity.normalized() * (20.0 if ball_type == "pierce" else 12.0)
            draw_line(pos, pos - tail, Color(color.r, color.g, color.b, 0.32), radius * 1.7)
        if ball_type != "normal":
            draw_circle(pos, radius + 9.0 + pulse * 4.0, Color(color.r, color.g, color.b, 0.12 + pulse * 0.08))
            draw_arc(pos, radius + 5.0, 0.0, TAU, 18, Color(color.r, color.g, color.b, 0.85), 2.5)
        draw_circle(pos, radius, color)
        draw_circle(pos + Vector2(-radius * 0.28, -radius * 0.28), radius * 0.3, Color(1.0, 1.0, 1.0, 0.9))

func _color_for_type(ball_type: String) -> Color:
    match ball_type:
        "splitter":
            return Color(1.0, 0.18, 0.92, 1.0)
        "poison":
            return Color(0.22, 1.0, 0.28, 1.0)
        "pierce":
            return Color(1.0, 0.42, 0.06, 1.0)
        _:
            return Color(0.82, 0.94, 1.0, 1.0)
