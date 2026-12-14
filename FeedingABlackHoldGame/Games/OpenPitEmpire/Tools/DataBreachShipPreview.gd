extends SceneTree

# Render the real ship renderer with no gameplay or save writes.
func _initialize() -> void:
    call_deferred("_render_preview")

func _render_preview() -> void:
    root.size = Vector2i(1280, 720)
    RenderingServer.set_default_clear_color(Color("07111e"))
    var scene_script := load("res://Games/OpenPitEmpire/Tools/DataBreachShipPreviewScene.gd")
    var renderer_script := load("res://Games/OpenPitEmpire/Scenes/OpenPitEmpireShipRenderer.gd")
    for index in range(3):
        var scene: Node2D = scene_script.new()
        scene.runtime_stats = {"move_speed": 580.0, "attack_radius": 0.0, "pickup_radius": 0.0, "run_time": 30.0}
        scene.time_left = 30.0
        scene.spawn_position = Vector2(99999.0, 99999.0)
        scene.ship_vel = Vector2(0.0, -580.0) if index > 0 else Vector2.ZERO
        scene.ship_glow_phase = 1.0
        scene.overdrive_timer = 1.0 if index == 2 else 0.0
        scene.visual_rotation = 0.0
        root.add_child(scene)
        var renderer: Node2D = renderer_script.new()
        renderer.scene_ref = scene
        renderer.position = Vector2(240.0 + index * 400.0, 310.0)
        renderer.scale = Vector2(4.0, 4.0)
        scene.add_child(renderer)
        var label := Label.new()
        label.text = ["IDLE", "THRUST", "OVERDRIVE"][index]
        label.position = Vector2(140.0 + index * 400.0, 570.0)
        label.size.x = 200.0
        label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
        label.add_theme_font_size_override("font_size", 26)
        scene.add_child(label)
    await process_frame
    await RenderingServer.frame_post_draw
    var output := "res://../assets/Data Breach/review/ship_afterburners_preview.png"
    var error := root.get_texture().get_image().save_png(output)
    print("DATA_BREACH_SHIP_PREVIEW: ", error)
    quit(error)
