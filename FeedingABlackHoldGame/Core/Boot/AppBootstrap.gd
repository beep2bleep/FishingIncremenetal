extends Node

# Keep these resources alive so all themes and explicit font overrides share
# the same fallback even on systems without Chinese fonts installed.
const UI_FONTS := [
    preload("res://Theme/Exo2-Bold.ttf"),
    preload("res://Theme/Exo2-BoldItalic.ttf"),
    preload("res://Theme/Montserrat-SemiBold.ttf"),
    preload("res://Theme/Poppins-Bold.ttf"),
    preload("res://Theme/Poppins-Regular.ttf"),
    preload("res://Theme/Poppins-SemiBold.ttf"),
    preload("res://Theme/RobotoMono-SemiBold.ttf"),
]
const CHINESE_FONT := preload("res://Theme/Fallbacks/NotoSansCJKsc-Regular.otf")

func _ready() -> void:
    if ProjectSettings.get_setting("global/DataBreachIncMode", false):
        var theme := preload("res://Theme/Theme.tres")
        for font in UI_FONTS + [ThemeDB.fallback_font, ThemeDB.get_default_theme().default_font, theme.get_font("font", "CheckBox")]:
            if font != null and not font.fallbacks.has(CHINESE_FONT):
                var fallbacks: Array[Font] = font.fallbacks
                fallbacks.append(CHINESE_FONT)
                font.fallbacks = fallbacks
    call_deferred("_open_configured_start_scene")

func _open_configured_start_scene() -> void:
    if "--verify-build" in OS.get_cmdline_user_args():
        var verification_scene := str(ProjectSettings.get_setting("application/run/build_verification_scene", ""))
        if verification_scene.is_empty():
            push_error("No build verification scene configured")
            get_tree().quit(1)
            return
        get_tree().change_scene_to_file(verification_scene)
        return
    if not Util.is_all_high_level_mode_active():
        Util.set_active_game_id(Util.get_high_level_mode_id())
    Global.current_game_mode_data = null
    Global.ensure_default_game_mode_data()
    Global.new_game()
    Global.start_in_upgrade_scene = Util.should_start_in_upgrade_scene_from_configuration()
    Global.load_saved_run = false
    get_tree().change_scene_to_file(Util.get_configured_start_scene_path())
