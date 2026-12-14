extends Control

const SETTINGS_SCENE: PackedScene = preload("res://Settings.tscn")
const STAR_TEXTURE: Texture2D = preload("res://Art/star_tiny.png")
const BACKGROUND_PARTICLE_MATERIAL: Material = preload("res://Upgrade Tree Particles.tres")
const CROSS_GAME_BONUSES := preload("res://CrossGameBonuses.gd")
const MULTI_GAME_MODE := preload("res://MultiGameMode.gd")
const OPEN_PIT_PROGRESS_SCRIPT := preload("res://Games/OpenPitEmpire/OpenPitEmpireProgress.gd")
const OPEN_PIT_PLANET_DATA_SCRIPT := preload("res://Games/OpenPitEmpire/OpenPitEmpirePlanetData.gd")

const TITLE_TEXT_KEY := "MAIN MENU"
const VANGUARD_BUTTON_TEXT := "VANGUARD"
const MINING_BUTTON_TEXT := "DEEPCORE"
const OPEN_PIT_BUTTON_TEXT := "DATA BREACH INC."
const RED_SKY_BUTTON_TEXT := "RED SKY DEFENSE"
const TURKEY_BUTTON_TEXT := "TURKEY"
const REEL_BUTTON_TEXT := "REEL INTO DARKNESS"
const COMBINED_BUTTON_TEXT := "COMBINED MODE"
const VANGUARD_LAUNCHER_DETAIL_KEY := "GAME_LAUNCHER_VANGUARD_CARD_DETAIL"
const MINING_LAUNCHER_DETAIL_KEY := "GAME_LAUNCHER_DEEPCORE_CARD_DETAIL"
const OPEN_PIT_LAUNCHER_DETAIL_KEY := "GAME_LAUNCHER_DATA_BREACH_CARD_DETAIL"
const RED_SKY_LAUNCHER_DETAIL_KEY := "GAME_LAUNCHER_RED_SKY_CARD_DETAIL"
const TURKEY_LAUNCHER_DETAIL_KEY := "GAME_LAUNCHER_TURKEY_CARD_DETAIL"
const REEL_LAUNCHER_DETAIL_KEY := "GAME_LAUNCHER_REEL_CARD_DETAIL"
const DATA_BREACH_LAUNCHER_SUBTITLE_KEY := "GAME_LAUNCHER_DATA_BREACH_SUBTITLE"
const DATA_BREACH_LOCK_TEXT_KEY := "GAME_LAUNCHER_DATA_BREACH_LOCK"
const LANGUAGE_BUTTON_WIDTH := 340.0
const LANGUAGE_BUTTON_FONT_SIZE := 20
const LANGUAGE_BUTTON_TITLE_FONT_SIZE := 26
const LANGUAGE_BUTTON_SELECTED_FONT_SIZE := 36
const LANGUAGE_BUTTON_LIST_FONT_SIZE := 24
const LANGUAGE_BUTTON_ROW_FLAG_WIDTH := 56
const LANGUAGE_BUTTON_ROW_FLAG_HEIGHT := 36
const LANGUAGE_LEFTBAR_LIST_FLAG_WIDTH := 42
const LANGUAGE_LEFTBAR_LIST_FLAG_HEIGHT := 27
const LANGUAGE_LEFTBAR_LIST_ROW_SEP := 9
const LANGUAGE_LEFTBAR_LIST_VSEP := 6
const SETTINGS_PANEL_LEFT_GUTTER := LANGUAGE_BUTTON_WIDTH + 88.0
const LANGUAGE_PANEL_COLUMNS := 3
const LANGUAGE_ENTRY_FONT_SIZE := 44
const LANGUAGE_ENTRY_HEIGHT := 112
const FLAG_ICON_WIDTH := 56
const FLAG_ICON_HEIGHT := 36
const GAME_CARD_COLUMNS := 2
const GAME_CARD_IMAGE_HEIGHT := 208
# Do not shrink preview below ~77% of GAME_CARD_IMAGE_HEIGHT; long translations use taller cards first.
const GAME_CARD_MIN_IMAGE_HEIGHT := 160
const GAME_CARD_TITLE_FONT_SIZE := 30
const GAME_CARD_MIN_TITLE_FONT_SIZE := 22
const GAME_CARD_DETAIL_FONT_SIZE := 14
const GAME_CARD_MIN_DETAIL_FONT_SIZE := 12
const BACKGROUND_TWEEN_DURATION := 2.0
const MENU_NEUTRAL_BG := Color(0.09, 0.1, 0.12, 1.0)
const GAME_LAUNCHER_PANEL_MIN_WIDTH := 1080.0
const GAME_LAUNCHER_PANEL_MAX_WIDTH := 1680.0
const GAME_LAUNCHER_PANEL_VIEWPORT_RATIO := 0.94
const GAME_LAUNCHER_RIGHT_MARGIN := 16.0
const GAME_CARD_HOVER_VOLUME_DB_OFFSET := 0.0
const GAME_CARD_HOVER_SCALE := 1.04
const GAME_CARD_HOVER_DURATION := 0.16
const GAME_CARD_RESET_DURATION := 0.3
const DATA_BREACH_PREVIEW_FOCUS_Y := 0.5
const DATA_BREACH_PREVIEW_ZOOM := 1.2
const SHOW_ALL_MODES_IN_BUILD_SETTING := "global/ShowAllModesInBuild"
const DATA_BREACH_INC_MODE_SETTING := "global/DataBreachIncMode"

@onready var background_rect: ColorRect = get_node_or_null("Background") as ColorRect
@onready var center_container: CenterContainer = get_node_or_null("CenterContainer") as CenterContainer
@onready var launcher_panel: PanelContainer = get_node_or_null("CenterContainer/PanelContainer") as PanelContainer
@onready var title_label: Label = get_node_or_null("CenterContainer/PanelContainer/MarginContainer/VBoxContainer/TitleLabel") as Label
@onready var subtitle_label: Label = get_node_or_null("CenterContainer/PanelContainer/MarginContainer/VBoxContainer/SubtitleLabel") as Label
@onready var vanguard_button: Button = get_node_or_null("CenterContainer/PanelContainer/MarginContainer/VBoxContainer/VanguardButton") as Button
@onready var mining_button: Button = get_node_or_null("CenterContainer/PanelContainer/MarginContainer/VBoxContainer/MiningButton") as Button
@onready var open_pit_button: Button = get_node_or_null("CenterContainer/PanelContainer/MarginContainer/VBoxContainer/OpenPitButton") as Button
@onready var red_sky_button: Button = get_node_or_null("CenterContainer/PanelContainer/MarginContainer/VBoxContainer/RedSkyButton") as Button
@onready var turkey_button: Button = get_node_or_null("CenterContainer/PanelContainer/MarginContainer/VBoxContainer/TurkeyButton") as Button
@onready var reel_button: Button = get_node_or_null("CenterContainer/PanelContainer/MarginContainer/VBoxContainer/ReelButton") as Button
@onready var combined_button: Button = get_node_or_null("CenterContainer/PanelContainer/MarginContainer/VBoxContainer/CombinedButton") as Button

var settings_button: Button
var reset_all_meta_progress_button: Button
var settings_panel: PanelContainer
var settings_title_label: Label
var settings_content: Settings
var settings_quit_button: Button
var settings_close_button: Button
var reset_all_meta_progress_dialog: ConfirmationDialog
var language_button: Button
var language_panel: PanelContainer
var language_title_label: Label
var language_list_container: GridContainer
var language_close_button: Button
var language_button_title_label: Label
var language_button_selected_header_label: Label
var language_button_selected_flag: TextureRect
var language_button_selected_value_label: Label
var language_button_preview_list: VBoxContainer
var language_flag_cache: Dictionary = {}
var currency_strip: HBoxContainer
var currency_count_labels: Dictionary = {}
var multi_tier_dialog: ConfirmationDialog
var multi_summary_overlay: ColorRect
var game_cards_grid: GridContainer
var row_divers_free_aim_button: Button
var row_divers_wishlist_button: Button
var row_divers_button: Button
var game_card_texture_cache: Dictionary = {}
var background_particles_root: Node2D
var background_particles_light: GPUParticles2D
var background_particles_dark: GPUParticles2D
var background_color_tween: Tween
var last_hovered_game_id: String = ""
var game_card_fit_queued: bool = false

func _ready() -> void:
    if Util.is_row_divers_game_active():
        VirtualCursor.set_gameplay_pointer_hidden(false)
        VirtualCursor.set_scene_enabled(true)
        var controller_hints = preload("res://Games/RowDivers/RowDiversInputHints.gd").new()
        controller_hints.context = "menu"
        add_child(controller_hints)
        controller_hints.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_WIDE)
        controller_hints.offset_top = -42
        controller_hints.offset_bottom = -8
    Global.game_state = Util.GAME_STATES.MAIN_MENU
    Util.set_high_level_mode_id(Util.HIGH_LEVEL_MODE_ALL)
    _apply_open_pit_launcher_availability()
    _setup_background_fx()
    _setup_game_cards()
    if Util.is_row_divers_game_active():
        preload("res://Games/RowDivers/RowDiversProgress.gd").free_aim_mode = true
    _setup_row_divers_button()
    if Util.is_row_divers_game_active():
        MusicPlayer.stop()
        var row_audio = preload("res://Games/RowDivers/RowDiversAudio.gd").new()
        add_child(row_audio)
        row_audio.play_music(false)
    _setup_settings_panel()
    _setup_reset_all_meta_progress_controls()
    _setup_language_panel()
    _setup_multi_tier_dialog()
    _setup_multi_summary_overlay()
    _refresh_text()
    _apply_data_breach_inc_launcher_mode()
    _apply_vanguard_launcher_mode()
    _apply_deepcore_launcher_mode()
    _warm_deepcore_upgrade_screen()
    _apply_background_palette(_get_background_palette_for_game(""), false)
    _refresh_launcher_panel_layout()
    if not get_viewport().size_changed.is_connected(_on_viewport_size_changed):
        get_viewport().size_changed.connect(_on_viewport_size_changed)

    if vanguard_button != null and not vanguard_button.pressed.is_connected(_on_vanguard_button_pressed):
        vanguard_button.pressed.connect(_on_vanguard_button_pressed)
    if mining_button != null and not mining_button.pressed.is_connected(_on_mining_button_pressed):
        mining_button.pressed.connect(_on_mining_button_pressed)
    if open_pit_button != null and not open_pit_button.pressed.is_connected(_on_open_pit_button_pressed):
        open_pit_button.pressed.connect(_on_open_pit_button_pressed)
    if red_sky_button != null and not red_sky_button.pressed.is_connected(_on_red_sky_button_pressed):
        red_sky_button.pressed.connect(_on_red_sky_button_pressed)
    if turkey_button != null and not turkey_button.pressed.is_connected(_on_turkey_button_pressed):
        turkey_button.pressed.connect(_on_turkey_button_pressed)
    if reel_button != null and not reel_button.pressed.is_connected(_on_reel_button_pressed):
        reel_button.pressed.connect(_on_reel_button_pressed)
    if combined_button != null and not combined_button.pressed.is_connected(_on_combined_button_pressed):
        combined_button.pressed.connect(_on_combined_button_pressed)

    if _is_data_breach_inc_mode():
        if open_pit_button != null:
            open_pit_button.grab_focus()
    elif _is_vanguard_launcher_mode():
        if vanguard_button != null:
            vanguard_button.grab_focus()
    elif _is_deepcore_launcher_mode():
        if mining_button != null:
            mining_button.grab_focus()
    elif _is_row_divers_launcher_mode():
        if row_divers_free_aim_button != null:
            row_divers_free_aim_button.grab_focus()
    elif vanguard_button != null:
        vanguard_button.grab_focus()

    call_deferred("_show_pending_multi_mode_summary")
    Callable(self, "_initial_game_card_layout_after_ready").call_deferred()
    if Util.is_row_divers_game_active(): RailwayController.configure_menu(self)

func controller_menu() -> Dictionary:
    if _is_language_panel_open():
        return {"surface": language_panel, "default": language_close_button, "context": "language", "back": _hide_language_panel}
    if _is_settings_panel_open():
        var credits := settings_content.controller_credits_open()
        return {"surface": settings_panel, "default": settings_content.get_node("%Hide Credits") if credits else settings_content.get_node("%Main Volume"), "context": "credits" if credits else "settings", "back": _controller_back}
    return {"surface": self, "default": row_divers_free_aim_button, "context": "menu", "back": _on_settings_button_pressed, "start": _on_row_divers_button_pressed}

func _controller_back() -> void:
    if settings_content.controller_back(): return
    _hide_settings_panel()

func _initial_game_card_layout_after_ready() -> void:
    await get_tree().process_frame
    await get_tree().process_frame
    _queue_fit_game_cards()
    if Util.is_row_divers_game_active():
        preload("res://Games/RowDivers/RowDiversStyle.gd").apply_fonts(self)
        preload("res://Games/RowDivers/RowDiversArtControl.gd").install(self)
        if title_label != null:
            title_label.add_theme_font_override("font", preload("res://Theme/Exo2-Bold.ttf"))

func _on_viewport_size_changed() -> void:
    _layout_background_fx()
    _refresh_launcher_panel_layout()
    _refresh_game_card_layout()

func _notification(what: int) -> void:
    if what == NOTIFICATION_TRANSLATION_CHANGED:
        _refresh_text()

func _input(event: InputEvent) -> void:
    if Util.is_row_divers_game_active() and (event is InputEventJoypadButton or event is InputEventJoypadMotion): return
    if not event.is_action_pressed("escape") and not event.is_action_pressed("back"):
        return
    if _is_language_panel_open():
        _hide_language_panel()
        get_viewport().set_input_as_handled()
        return
    if _is_settings_panel_open():
        if settings_content.controller_back():
            get_viewport().set_input_as_handled()
            return
        _hide_settings_panel()
        get_viewport().set_input_as_handled()
        return
    _on_settings_button_pressed()
    get_viewport().set_input_as_handled()

func _on_vanguard_button_pressed() -> void:
    _start_game(Util.ACTIVE_GAME_VANGUARD)

func _on_mining_button_pressed() -> void:
    _start_game(Util.ACTIVE_GAME_MINING)

func _on_red_sky_button_pressed() -> void:
    _start_game(Util.ACTIVE_GAME_RED_SKY)

func _on_open_pit_button_pressed() -> void:
    if not _is_open_pit_launcher_available():
        return
    _start_game(Util.ACTIVE_GAME_OPEN_PIT)

func _on_turkey_button_pressed() -> void:
    _start_game(Util.ACTIVE_GAME_TURKEY)

func _on_reel_button_pressed() -> void:
    _start_game(Util.ACTIVE_GAME_REEL_INTO_DARKNESS)

func _on_combined_button_pressed() -> void:
    var highest_completed_tier: int = MULTI_GAME_MODE.get_highest_completed_tier()
    if highest_completed_tier <= 0:
        MULTI_GAME_MODE.start_tier(1)
        return
    _show_multi_tier_dialog()

func _start_game(game_id: String) -> void:
    _hide_settings_panel()
    _hide_language_panel()
    if game_id == Util.HIGH_LEVEL_MODE_ALL:
        Util.set_active_game_id(Util.ACTIVE_GAME_VANGUARD)
        Util.set_high_level_mode_id(Util.HIGH_LEVEL_MODE_ALL)
        SceneChanger.change_to_new_scene(Util.get_game_hub_scene_path(), null, 0.2)
        return
    Util.set_active_game_id(game_id)
    Util.set_high_level_mode_id(Util.HIGH_LEVEL_MODE_ALL)
    SaveHandler.load_fishing_progress()
    Global.current_game_mode_data = null
    Global.ensure_default_game_mode_data()
    Global.new_game()

    Global.start_in_upgrade_scene = true
    Global.load_saved_run = false

    if game_id == Util.ACTIVE_GAME_MINING or game_id == Util.ACTIVE_GAME_OPEN_PIT or game_id == Util.ACTIVE_GAME_OPEN_PIT_ORBIT or game_id == Util.ACTIVE_GAME_RED_SKY or game_id == Util.ACTIVE_GAME_TURKEY or game_id == Util.ACTIVE_GAME_REEL_INTO_DARKNESS:
        _refresh_gameanalytics_session_after_transition()
        SceneChanger.change_to_new_scene(Util.get_upgrade_scene_path(), null, 0.2)
        return
    if game_id == Util.ACTIVE_GAME_ROW_DIVERS:
        _refresh_gameanalytics_session_after_transition()
        var entry_path = Util.get_direct_launch_scene_path()
        Global.start_in_upgrade_scene = entry_path == Util.get_upgrade_scene_path()
        SceneChanger.change_to_new_scene(entry_path, null, 0.2)
        return
    SceneChanger.change_to_new_scene(Util.get_main_scene_path(), null, 0.2)

func _refresh_gameanalytics_session_after_transition() -> void:
    if GameAnalytics == null:
        return
    if GameAnalytics.has_method("refresh_active_game_session_deferred"):
        GameAnalytics.refresh_active_game_session_deferred(1.0, true)
        return
    if not GameAnalytics.has_method("refresh_active_game_session"):
        return
    GameAnalytics.call_deferred("refresh_active_game_session", true)

func _refresh_text() -> void:
    if title_label != null and is_instance_valid(title_label):
        if _is_row_divers_launcher_mode():
            title_label.text = "RAILWAY FURY"
        elif _is_data_breach_inc_mode():
            title_label.text = OPEN_PIT_BUTTON_TEXT
        elif _is_vanguard_launcher_mode():
            title_label.text = tr(VANGUARD_BUTTON_TEXT)
        elif _is_deepcore_launcher_mode():
            title_label.text = tr(MINING_BUTTON_TEXT)
        else:
            title_label.text = tr(TITLE_TEXT_KEY)
    if subtitle_label != null and is_instance_valid(subtitle_label):
        if _is_row_divers_launcher_mode():
            subtitle_label.text = tr("DEMO MODE — DEFEAT THE FIRST BOSS") if preload("res://Games/RowDivers/RowDiversDemo.gd").enabled() else tr("FOUR CROWNS. ONE LAST CHOICE.")
        elif _is_data_breach_inc_mode():
            subtitle_label.text = tr(DATA_BREACH_LAUNCHER_SUBTITLE_KEY)
        elif _is_vanguard_launcher_mode():
            subtitle_label.text = tr(VANGUARD_LAUNCHER_DETAIL_KEY)
        elif _is_deepcore_launcher_mode():
            subtitle_label.text = tr(MINING_LAUNCHER_DETAIL_KEY)
        else:
            subtitle_label.text = tr("PLAY_NEW_MODES")
    _refresh_game_card_text(vanguard_button, Util.ACTIVE_GAME_VANGUARD)
    _refresh_game_card_text(mining_button, Util.ACTIVE_GAME_MINING)
    _refresh_game_card_text(open_pit_button, Util.ACTIVE_GAME_OPEN_PIT)
    _refresh_game_card_text(red_sky_button, Util.ACTIVE_GAME_RED_SKY)
    _refresh_game_card_text(turkey_button, Util.ACTIVE_GAME_TURKEY)
    _refresh_game_card_text(reel_button, Util.ACTIVE_GAME_REEL_INTO_DARKNESS)
    _refresh_game_card_text(combined_button, Util.HIGH_LEVEL_MODE_ALL)
    _refresh_game_card_text(row_divers_button, Util.ACTIVE_GAME_ROW_DIVERS)
    _refresh_game_card_text(row_divers_free_aim_button, Util.ACTIVE_GAME_ROW_DIVERS)
    _refresh_countermeasure_card_locks()
    _refresh_currency_strip()
    _refresh_multi_tier_dialog_text()
    _refresh_reset_all_meta_progress_visibility()

    if settings_button != null and is_instance_valid(settings_button):
        settings_button.text = tr("UI_SETTINGS")
    if reset_all_meta_progress_button != null and is_instance_valid(reset_all_meta_progress_button):
        reset_all_meta_progress_button.text = tr("MAIN_RESET_ALL_META_PROGRESS")
    if settings_title_label != null and is_instance_valid(settings_title_label):
        settings_title_label.text = tr("UI_SETTINGS_TITLE")
    if settings_quit_button != null and is_instance_valid(settings_quit_button):
        settings_quit_button.text = tr("QUIT")
    if settings_close_button != null and is_instance_valid(settings_close_button):
        settings_close_button.text = tr("UI_BACK")
    if reset_all_meta_progress_dialog != null and is_instance_valid(reset_all_meta_progress_dialog):
        reset_all_meta_progress_dialog.title = tr("MAIN_CONFIRM_RESET_ALL_META_TITLE")
        reset_all_meta_progress_dialog.dialog_text = tr("MAIN_CONFIRM_RESET_ALL_META_BODY")
        var reset_ok_button: Button = reset_all_meta_progress_dialog.get_ok_button()
        if reset_ok_button != null:
            reset_ok_button.text = tr("UI_YES")
        var reset_cancel_button: Button = reset_all_meta_progress_dialog.get_cancel_button()
        if reset_cancel_button != null:
            reset_cancel_button.text = tr("UI_NO")
    if language_button != null and is_instance_valid(language_button):
        language_button.text = ""
        language_button.tooltip_text = ""
    if language_title_label != null and is_instance_valid(language_title_label):
        language_title_label.text = tr("LANGUAGE")
    if language_close_button != null and is_instance_valid(language_close_button):
        language_close_button.text = tr("UI_BACK")
    if language_button_title_label != null and is_instance_valid(language_button_title_label):
        language_button_title_label.text = tr("LANGUAGE")
    if language_button_selected_header_label != null and is_instance_valid(language_button_selected_header_label):
        language_button_selected_header_label.text = tr("UI_SELECTED_LANGUAGE")
    if language_button_selected_flag != null and is_instance_valid(language_button_selected_flag):
        language_button_selected_flag.texture = _get_flag_texture_for_locale(SaveHandler.locale)
    if language_button_selected_value_label != null and is_instance_valid(language_button_selected_value_label):
        language_button_selected_value_label.text = str(SaveHandler.supported_locales.get(SaveHandler.locale, SaveHandler.locale))

    _rebuild_language_buttons()
    _rebuild_language_button_preview()
    _queue_fit_game_cards()

func _setup_settings_panel() -> void:
    if settings_button != null and is_instance_valid(settings_button):
        return

    settings_button = Button.new()
    settings_button.name = "SettingsButton"
    settings_button.anchor_left = 1.0
    settings_button.anchor_top = 0.0
    settings_button.anchor_right = 1.0
    settings_button.anchor_bottom = 0.0
    settings_button.offset_left = -200.0
    settings_button.offset_top = 16.0
    settings_button.offset_right = -16.0
    settings_button.offset_bottom = 104.0
    settings_button.focus_mode = Control.FOCUS_ALL
    settings_button.custom_minimum_size = Vector2(184, 88)
    settings_button.add_theme_font_size_override("font_size", 26)
    settings_button.pressed.connect(_on_settings_button_pressed)
    _style_utility_button(settings_button)
    add_child(settings_button)

    settings_panel = PanelContainer.new()
    settings_panel.name = "SettingsPanel"
    settings_panel.anchor_left = 0.0
    settings_panel.anchor_top = 0.0
    settings_panel.anchor_right = 1.0
    settings_panel.anchor_bottom = 1.0
    settings_panel.offset_left = SETTINGS_PANEL_LEFT_GUTTER
    settings_panel.offset_top = 16.0
    settings_panel.offset_right = -16.0
    settings_panel.offset_bottom = -96.0 if Util.is_row_divers_game_active() else -16.0
    settings_panel.z_index = 50
    settings_panel.visible = false
    settings_panel.mouse_filter = Control.MOUSE_FILTER_STOP
    _style_utility_panel(settings_panel)
    add_child(settings_panel)

    var margin := MarginContainer.new()
    margin.add_theme_constant_override("margin_left", 12)
    margin.add_theme_constant_override("margin_top", 12)
    margin.add_theme_constant_override("margin_right", 12)
    margin.add_theme_constant_override("margin_bottom", 12)
    settings_panel.add_child(margin)

    var vbox := VBoxContainer.new()
    vbox.add_theme_constant_override("separation", 12)
    vbox.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    vbox.size_flags_vertical = Control.SIZE_EXPAND_FILL
    margin.add_child(vbox)

    settings_title_label = Label.new()
    settings_title_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    settings_title_label.add_theme_font_size_override("font_size", 46)
    vbox.add_child(settings_title_label)

    settings_content = SETTINGS_SCENE.instantiate() as Settings
    if settings_content != null:
        settings_content.name = "SettingsContent"
        settings_content.size_flags_horizontal = Control.SIZE_EXPAND_FILL
        settings_content.size_flags_vertical = Control.SIZE_EXPAND_FILL
        if Util.is_row_divers_game_active():
            var scroll := ScrollContainer.new()
            scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
            vbox.add_child(scroll)
            scroll.add_child(settings_content)
        else:
            settings_content.scale = Vector2(1.7, 1.7)
            vbox.add_child(settings_content)

    settings_quit_button = Button.new()
    settings_quit_button.name = "SettingsQuitButton"
    settings_quit_button.focus_mode = Control.FOCUS_ALL
    settings_quit_button.custom_minimum_size = Vector2(0, 120)
    settings_quit_button.add_theme_font_size_override("font_size", 30)
    settings_quit_button.pressed.connect(_on_settings_quit_pressed)
    _style_utility_button(settings_quit_button)
    vbox.add_child(settings_quit_button)

    settings_close_button = Button.new()
    settings_close_button.name = "SettingsCloseButton"
    settings_close_button.focus_mode = Control.FOCUS_ALL
    settings_close_button.custom_minimum_size = Vector2(0, 150)
    settings_close_button.add_theme_font_size_override("font_size", 34)
    settings_close_button.pressed.connect(_hide_settings_panel)
    _style_utility_button(settings_close_button)
    vbox.add_child(settings_close_button)

func _setup_reset_all_meta_progress_controls() -> void:
    if reset_all_meta_progress_button != null and is_instance_valid(reset_all_meta_progress_button):
        return

    reset_all_meta_progress_button = Button.new()
    reset_all_meta_progress_button.name = "ResetAllMetaProgressButton"
    reset_all_meta_progress_button.anchor_left = 1.0
    reset_all_meta_progress_button.anchor_top = 0.0
    reset_all_meta_progress_button.anchor_right = 1.0
    reset_all_meta_progress_button.anchor_bottom = 0.0
    reset_all_meta_progress_button.offset_left = -280.0
    reset_all_meta_progress_button.offset_top = 112.0
    reset_all_meta_progress_button.offset_right = -16.0
    reset_all_meta_progress_button.offset_bottom = 200.0
    reset_all_meta_progress_button.z_index = 10
    reset_all_meta_progress_button.focus_mode = Control.FOCUS_NONE
    reset_all_meta_progress_button.custom_minimum_size = Vector2(264.0, 88.0)
    reset_all_meta_progress_button.add_theme_font_size_override("font_size", 22)
    reset_all_meta_progress_button.pressed.connect(_on_reset_all_meta_progress_pressed)
    _style_utility_button(reset_all_meta_progress_button)
    add_child(reset_all_meta_progress_button)

    reset_all_meta_progress_dialog = ConfirmationDialog.new()
    reset_all_meta_progress_dialog.name = "ResetAllMetaProgressDialog"
    reset_all_meta_progress_dialog.confirmed.connect(_on_reset_all_meta_progress_confirmed)
    add_child(reset_all_meta_progress_dialog)
    _refresh_reset_all_meta_progress_visibility()

func _setup_game_cards() -> void:
    if game_cards_grid != null and is_instance_valid(game_cards_grid):
        return
    if title_label == null or subtitle_label == null:
        return
    var root_vbox := title_label.get_parent() as VBoxContainer
    if root_vbox == null:
        return

    game_cards_grid = GridContainer.new()
    game_cards_grid.name = "GameCardsGrid"
    game_cards_grid.columns = GAME_CARD_COLUMNS
    game_cards_grid.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    game_cards_grid.size_flags_vertical = Control.SIZE_SHRINK_CENTER
    game_cards_grid.add_theme_constant_override("h_separation", 18)
    game_cards_grid.add_theme_constant_override("v_separation", 18)
    root_vbox.add_child(game_cards_grid)
    root_vbox.move_child(game_cards_grid, root_vbox.get_children().find(subtitle_label) + 1)
    _setup_currency_strip(root_vbox)

    _decorate_game_button(vanguard_button, Util.ACTIVE_GAME_VANGUARD)
    _decorate_game_button(mining_button, Util.ACTIVE_GAME_MINING)
    _decorate_game_button(open_pit_button, Util.ACTIVE_GAME_OPEN_PIT)
    _decorate_game_button(red_sky_button, Util.ACTIVE_GAME_RED_SKY)
    _decorate_game_button(turkey_button, Util.ACTIVE_GAME_TURKEY)
    _decorate_game_button(reel_button, Util.ACTIVE_GAME_REEL_INTO_DARKNESS)
    _decorate_game_button(combined_button, Util.HIGH_LEVEL_MODE_ALL)
    _apply_open_pit_launcher_availability()
    _apply_data_breach_inc_launcher_mode()
    _apply_vanguard_launcher_mode()
    _apply_deepcore_launcher_mode()
    _refresh_game_card_layout()

func _setup_currency_strip(root_vbox: VBoxContainer) -> void:
    if currency_strip != null and is_instance_valid(currency_strip):
        return
    currency_strip = HBoxContainer.new()
    currency_strip.name = "CrossCurrencyStrip"
    currency_strip.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
    currency_strip.alignment = BoxContainer.ALIGNMENT_CENTER
    currency_strip.add_theme_constant_override("separation", 12)
    root_vbox.add_child(currency_strip)
    root_vbox.move_child(currency_strip, root_vbox.get_children().find(subtitle_label) + 1)

    for currency_id in CROSS_GAME_BONUSES.CURRENCY_ORDER:
        var pill := PanelContainer.new()
        pill.mouse_filter = Control.MOUSE_FILTER_IGNORE
        var pill_style := StyleBoxFlat.new()
        var meta: Dictionary = CROSS_GAME_BONUSES.get_currency_metadata(currency_id)
        pill_style.bg_color = Color(0.05, 0.07, 0.1, 0.9)
        pill_style.border_color = Color(meta.get("color", Color.WHITE))
        pill_style.border_width_left = 2
        pill_style.border_width_top = 2
        pill_style.border_width_right = 2
        pill_style.border_width_bottom = 2
        pill_style.corner_radius_top_left = 10
        pill_style.corner_radius_top_right = 10
        pill_style.corner_radius_bottom_left = 10
        pill_style.corner_radius_bottom_right = 10
        pill.add_theme_stylebox_override("panel", pill_style)
        currency_strip.add_child(pill)

        var margin := MarginContainer.new()
        margin.add_theme_constant_override("margin_left", 8)
        margin.add_theme_constant_override("margin_top", 6)
        margin.add_theme_constant_override("margin_right", 10)
        margin.add_theme_constant_override("margin_bottom", 6)
        pill.add_child(margin)

        var row := HBoxContainer.new()
        row.add_theme_constant_override("separation", 6)
        margin.add_child(row)

        var icon := TextureRect.new()
        icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
        icon.custom_minimum_size = Vector2(26, 26)
        icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
        icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
        icon.texture = CROSS_GAME_BONUSES.get_currency_icon_texture(currency_id, 48)
        row.add_child(icon)

        var label := Label.new()
        label.mouse_filter = Control.MOUSE_FILTER_IGNORE
        label.add_theme_font_size_override("font_size", 22)
        label.add_theme_color_override("font_color", Color(0.95, 0.97, 1.0, 1.0))
        row.add_child(label)
        currency_count_labels[currency_id] = label

    _refresh_currency_strip()

func _refresh_currency_strip() -> void:
    for currency_id in currency_count_labels.keys():
        var label: Label = currency_count_labels[currency_id] as Label
        if label == null or not is_instance_valid(label):
            continue
        label.text = CROSS_GAME_BONUSES.get_currency_display_text(str(currency_id))

func _refresh_reset_all_meta_progress_visibility() -> void:
    if reset_all_meta_progress_button == null or not is_instance_valid(reset_all_meta_progress_button):
        return
    var should_show := Util.is_all_high_level_mode_active() and _should_show_all_modes_in_build() and not _is_data_breach_inc_mode()
    reset_all_meta_progress_button.visible = should_show
    reset_all_meta_progress_button.disabled = not should_show
    if not should_show and reset_all_meta_progress_dialog != null and is_instance_valid(reset_all_meta_progress_dialog):
        reset_all_meta_progress_dialog.hide()

func _setup_multi_tier_dialog() -> void:
    if multi_tier_dialog != null and is_instance_valid(multi_tier_dialog):
        return
    multi_tier_dialog = ConfirmationDialog.new()
    multi_tier_dialog.name = "MultiTierDialog"
    multi_tier_dialog.get_ok_button().hide()
    multi_tier_dialog.get_cancel_button().hide()
    add_child(multi_tier_dialog)

func _setup_multi_summary_overlay() -> void:
    if multi_summary_overlay != null and is_instance_valid(multi_summary_overlay):
        return
    multi_summary_overlay = ColorRect.new()
    multi_summary_overlay.name = "MultiSummaryOverlay"
    multi_summary_overlay.anchor_right = 1.0
    multi_summary_overlay.anchor_bottom = 1.0
    multi_summary_overlay.color = Color(0.01, 0.02, 0.04, 0.8)
    multi_summary_overlay.mouse_filter = Control.MOUSE_FILTER_STOP
    multi_summary_overlay.visible = false
    add_child(multi_summary_overlay)

func _refresh_multi_tier_dialog_text() -> void:
    if multi_tier_dialog == null or not is_instance_valid(multi_tier_dialog):
        return
    multi_tier_dialog.title = tr("MULTI_MODE_SELECT_TIER_TITLE")
    if multi_tier_dialog.visible:
        _rebuild_multi_tier_dialog_content()

func _show_multi_tier_dialog() -> void:
    if multi_tier_dialog == null or not is_instance_valid(multi_tier_dialog):
        return
    _rebuild_multi_tier_dialog_content()
    multi_tier_dialog.popup_centered(Vector2i(780, 640))

func _rebuild_multi_tier_dialog_content() -> void:
    if multi_tier_dialog == null:
        return
    var existing: Control = multi_tier_dialog.get_node_or_null("MultiTierRoot")
    if existing != null:
        existing.queue_free()
    var root := MarginContainer.new()
    root.name = "MultiTierRoot"
    root.set_anchors_preset(Control.PRESET_FULL_RECT)
    root.offset_left = 20.0
    root.offset_top = 20.0
    root.offset_right = -20.0
    root.offset_bottom = -20.0
    multi_tier_dialog.add_child(root)
    var vbox := VBoxContainer.new()
    vbox.add_theme_constant_override("separation", 12)
    root.add_child(vbox)

    var highest_completed_tier: int = MULTI_GAME_MODE.get_highest_completed_tier()
    var note := Label.new()
    note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    note.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    note.add_theme_font_size_override("font_size", 22)
    note.text = tr("MULTI_MODE_SELECT_TIER_NOTE") % [highest_completed_tier]
    vbox.add_child(note)

    for tier in MULTI_GAME_MODE.get_selectable_tiers():
        var button := Button.new()
        button.custom_minimum_size = Vector2(0.0, 72.0)
        button.add_theme_font_size_override("font_size", 28)
        button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
        var reward_text: String = tr("MULTI_MODE_TIER_REWARD_READY") if MULTI_GAME_MODE.tier_has_reward(tier) else tr("MULTI_MODE_TIER_REWARD_DONE")
        button.text = tr("MULTI_MODE_TIER_BUTTON") % [tier, reward_text]
        button.pressed.connect(_on_multi_tier_selected.bind(tier))
        vbox.add_child(button)

    var cancel_button := Button.new()
    cancel_button.custom_minimum_size = Vector2(0.0, 64.0)
    cancel_button.add_theme_font_size_override("font_size", 24)
    cancel_button.text = tr("UI_CANCEL")
    cancel_button.pressed.connect(func() -> void:
        if multi_tier_dialog != null:
            multi_tier_dialog.hide()
    )
    vbox.add_child(cancel_button)
    if AudioManager != null and AudioManager.has_method("connect_hover_sound"):
        AudioManager.connect_hover_sound(vbox)

func _on_multi_tier_selected(tier: int) -> void:
    if multi_tier_dialog != null:
        multi_tier_dialog.hide()
    MULTI_GAME_MODE.start_tier(tier)

func _show_pending_multi_mode_summary() -> void:
    var summary: Dictionary = MULTI_GAME_MODE.consume_pending_summary()
    if summary.is_empty():
        return
    _refresh_currency_strip()
    _show_multi_summary_overlay(summary)

func _show_multi_summary_overlay(summary: Dictionary) -> void:
    if multi_summary_overlay == null:
        return
    for child in multi_summary_overlay.get_children():
        child.queue_free()
    var root := MarginContainer.new()
    root.set_anchors_preset(Control.PRESET_FULL_RECT)
    root.offset_left = 60.0
    root.offset_top = 44.0
    root.offset_right = -60.0
    root.offset_bottom = -44.0
    multi_summary_overlay.add_child(root)

    var panel := PanelContainer.new()
    panel.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    panel.size_flags_vertical = Control.SIZE_EXPAND_FILL
    panel.add_theme_stylebox_override("panel", _make_multi_summary_panel_style())
    root.add_child(panel)

    var margin := MarginContainer.new()
    margin.add_theme_constant_override("margin_left", 28)
    margin.add_theme_constant_override("margin_top", 24)
    margin.add_theme_constant_override("margin_right", 28)
    margin.add_theme_constant_override("margin_bottom", 24)
    panel.add_child(margin)

    var vbox := VBoxContainer.new()
    vbox.add_theme_constant_override("separation", 16)
    margin.add_child(vbox)

    var success: bool = bool(summary.get("success", false))
    var tier: int = int(summary.get("tier", 0))
    var rewarded_gems: int = int(summary.get("rewarded_gems", 0))
    var completed_steps: Array = summary.get("completed_steps", [])

    var title := Label.new()
    title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    title.add_theme_font_size_override("font_size", 38)
    var title_color: Color = Color(0.98, 0.98, 1.0, 1.0) if success else Color(1.0, 0.78, 0.72, 1.0)
    title.add_theme_color_override("font_color", title_color)
    title.text = tr("MULTI_MODE_SUMMARY_TITLE_SUCCESS") if success else tr("MULTI_MODE_SUMMARY_TITLE_FAILURE")
    vbox.add_child(title)


    var summary_label := Label.new()
    summary_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    summary_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    summary_label.add_theme_font_size_override("font_size", 22)
    summary_label.add_theme_color_override("font_color", Color(0.86, 0.91, 0.98, 0.96))
    if success:
        summary_label.text = tr("MULTI_MODE_RESULT_SUCCESS") % [tier, rewarded_gems] if rewarded_gems > 0 else tr("MULTI_MODE_RESULT_SUCCESS_NO_REWARD") % [tier]
    else:
        summary_label.text = tr("MULTI_MODE_RESULT_FAILURE") % [tier]
    vbox.add_child(summary_label)

    var total_meta := 0
    for step_variant in completed_steps:
        total_meta += int((step_variant as Dictionary).get("meta_reward", 0))
    var totals_label := Label.new()
    totals_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    totals_label.add_theme_font_size_override("font_size", 18)
    totals_label.add_theme_color_override("font_color", Color(0.76, 0.84, 0.94, 0.94))
    totals_label.text = tr("MULTI_MODE_SUMMARY_TOTALS") % [completed_steps.size(), total_meta]
    vbox.add_child(totals_label)

    var steps_row := HBoxContainer.new()
    steps_row.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    steps_row.size_flags_vertical = Control.SIZE_EXPAND_FILL
    steps_row.alignment = BoxContainer.ALIGNMENT_CENTER
    steps_row.add_theme_constant_override("separation", 12)
    steps_row.custom_minimum_size = Vector2(0.0, 420.0)
    vbox.add_child(steps_row)

    for step_variant in completed_steps:
        var step_data: Dictionary = step_variant
        steps_row.add_child(_build_multi_summary_step_card(step_data))

    var close_button := Button.new()
    close_button.text = tr("UI_CONTINUE")
    close_button.custom_minimum_size = Vector2(240.0, 56.0)
    close_button.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
    _style_utility_button(close_button)
    close_button.pressed.connect(func() -> void:
        if multi_summary_overlay != null:
            multi_summary_overlay.visible = false
    )
    vbox.add_child(close_button)
    multi_summary_overlay.visible = true

func _build_multi_summary_step_card(step_data: Dictionary) -> Control:
    var panel := PanelContainer.new()
    panel.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    panel.size_flags_vertical = Control.SIZE_EXPAND_FILL
    panel.custom_minimum_size = Vector2(210.0, 0.0)
    panel.add_theme_stylebox_override("panel", _make_multi_summary_step_style(bool(step_data.get("success", false))))
    var margin := MarginContainer.new()
    margin.add_theme_constant_override("margin_left", 14)
    margin.add_theme_constant_override("margin_top", 14)
    margin.add_theme_constant_override("margin_right", 14)
    margin.add_theme_constant_override("margin_bottom", 14)
    panel.add_child(margin)
    var vbox := VBoxContainer.new()
    vbox.add_theme_constant_override("separation", 8)
    margin.add_child(vbox)

    var header := Label.new()
    header.add_theme_font_size_override("font_size", 20)
    header.add_theme_color_override("font_color", Color(0.98, 0.98, 1.0, 1.0))
    var step_result_text: String = tr("MULTI_MODE_STEP_WON") if bool(step_data.get("success", false)) else tr("MULTI_MODE_STEP_FAILED")
    header.text = "%s  %s" % [str(step_data.get("game_name", "")), step_result_text]
    header.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    vbox.add_child(header)

    var objective := Label.new()
    objective.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    objective.add_theme_font_size_override("font_size", 15)
    objective.add_theme_color_override("font_color", Color(0.82, 0.9, 0.98, 0.95))
    objective.text = str(step_data.get("objective_text", ""))
    vbox.add_child(objective)

    var status := Label.new()
    status.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    status.add_theme_font_size_override("font_size", 15)
    var status_color: Color = Color(0.96, 0.94, 0.84, 0.96) if bool(step_data.get("success", false)) else Color(1.0, 0.8, 0.76, 0.96)
    status.add_theme_color_override("font_color", status_color)
    status.text = str(step_data.get("status_text", ""))
    vbox.add_child(status)

    var performance_text: String = str(step_data.get("performance_text", "")).strip_edges()
    if performance_text != "":
        var performance := Label.new()
        performance.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
        performance.add_theme_font_size_override("font_size", 14)
        performance.add_theme_color_override("font_color", Color(0.76, 0.88, 1.0, 0.96))
        performance.text = performance_text
        vbox.add_child(performance)

    var reward_text: String = str(step_data.get("meta_reward_label", ""))
    if reward_text != "":
        var reward := Label.new()
        reward.add_theme_font_size_override("font_size", 14)
        reward.add_theme_color_override("font_color", Color(0.7, 0.94, 0.76, 0.96))
        reward.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
        reward.text = tr("MULTI_MODE_STEP_META_REWARD") % [reward_text]
        vbox.add_child(reward)

    var chart_rows: Array = step_data.get("chart_rows", [])
    if not chart_rows.is_empty():
        var chart := VBoxContainer.new()
        chart.add_theme_constant_override("separation", 6)
        vbox.add_child(chart)
        for row_variant in chart_rows:
            chart.add_child(_build_multi_summary_chart_row(row_variant))
    return panel

func _build_multi_summary_chart_row(row_data: Dictionary) -> Control:
    var row := HBoxContainer.new()
    row.add_theme_constant_override("separation", 8)
    var label := Label.new()
    label.custom_minimum_size = Vector2(72.0, 20.0)
    label.add_theme_font_size_override("font_size", 12)
    label.add_theme_color_override("font_color", Color(0.88, 0.93, 0.99, 0.96))
    label.text = str(row_data.get("label", ""))
    label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    row.add_child(label)

    var bar := ProgressBar.new()
    bar.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    bar.max_value = maxf(1.0, float(row_data.get("max_value", row_data.get("value", 0.0))))
    bar.value = minf(float(row_data.get("value", 0.0)), bar.max_value)
    bar.show_percentage = false
    bar.custom_minimum_size = Vector2(0.0, 18.0)
    var fill := StyleBoxFlat.new()
    fill.bg_color = Color(row_data.get("color", Color(0.8, 0.8, 0.8, 1.0)))
    fill.corner_radius_top_left = 8
    fill.corner_radius_top_right = 8
    fill.corner_radius_bottom_left = 8
    fill.corner_radius_bottom_right = 8
    bar.add_theme_stylebox_override("fill", fill)
    var bg := StyleBoxFlat.new()
    bg.bg_color = Color(0.08, 0.11, 0.16, 0.96)
    bg.corner_radius_top_left = 8
    bg.corner_radius_top_right = 8
    bg.corner_radius_bottom_left = 8
    bg.corner_radius_bottom_right = 8
    bar.add_theme_stylebox_override("background", bg)
    row.add_child(bar)

    var value_label := Label.new()
    value_label.custom_minimum_size = Vector2(62.0, 20.0)
    value_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
    value_label.add_theme_font_size_override("font_size", 12)
    value_label.add_theme_color_override("font_color", Color(0.96, 0.97, 1.0, 0.96))
    value_label.text = str(row_data.get("value_text", ""))
    row.add_child(value_label)
    return row

func _make_multi_summary_panel_style() -> StyleBoxFlat:
    var style := StyleBoxFlat.new()
    style.bg_color = Color(0.03, 0.05, 0.09, 0.97)
    style.border_color = Color(0.34, 0.62, 0.96, 0.72)
    style.border_width_left = 2
    style.border_width_top = 2
    style.border_width_right = 2
    style.border_width_bottom = 2
    style.corner_radius_top_left = 16
    style.corner_radius_top_right = 16
    style.corner_radius_bottom_left = 16
    style.corner_radius_bottom_right = 16
    return style

func _make_multi_summary_step_style(success: bool) -> StyleBoxFlat:
    var style := StyleBoxFlat.new()
    style.bg_color = Color(0.06, 0.09, 0.14, 0.96) if success else Color(0.14, 0.08, 0.09, 0.96)
    style.border_color = Color(0.48, 0.86, 0.64, 0.78) if success else Color(0.96, 0.52, 0.44, 0.82)
    style.border_width_left = 2
    style.border_width_top = 2
    style.border_width_right = 2
    style.border_width_bottom = 2
    style.corner_radius_top_left = 12
    style.corner_radius_top_right = 12
    style.corner_radius_bottom_left = 12
    style.corner_radius_bottom_right = 12
    return style

func _decorate_game_button(button: Button, game_id: String) -> void:
    if button == null or not is_instance_valid(button):
        return
    if game_cards_grid == null or not is_instance_valid(game_cards_grid):
        return
    if bool(button.get_meta("game_card_ready", false)):
        return

    var parent := button.get_parent()
    if parent != null:
        parent.remove_child(button)
    game_cards_grid.add_child(button)

    var card_def: Dictionary = _get_game_card_definition(game_id)
    button.text = ""
    button.tooltip_text = "" if game_id == Util.ACTIVE_GAME_ROW_DIVERS else tr(str(card_def.get("title", game_id)))
    button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    button.focus_mode = Control.FOCUS_ALL
    button.mouse_filter = Control.MOUSE_FILTER_STOP
    if not button.mouse_entered.is_connected(_on_game_button_hovered.bind(game_id)):
        button.mouse_entered.connect(_on_game_button_hovered.bind(game_id))
    if not button.focus_entered.is_connected(_on_game_button_hovered.bind(game_id)):
        button.focus_entered.connect(_on_game_button_hovered.bind(game_id))
    if not button.mouse_exited.is_connected(_on_game_button_unhovered.bind(button)):
        button.mouse_exited.connect(_on_game_button_unhovered.bind(button))
    if not button.focus_exited.is_connected(_on_game_button_unhovered.bind(button)):
        button.focus_exited.connect(_on_game_button_unhovered.bind(button))
    if not button.resized.is_connected(_on_game_card_control_resized):
        button.resized.connect(_on_game_card_control_resized)
    button.add_theme_stylebox_override("normal", _make_game_card_style(Color(card_def.get("accent", Color(0.78, 0.84, 0.96, 1.0))), 0.0))
    button.add_theme_stylebox_override("hover", _make_game_card_style(Color(card_def.get("accent", Color(0.78, 0.84, 0.96, 1.0))), 0.06))
    button.add_theme_stylebox_override("pressed", _make_game_card_style(Color(card_def.get("accent", Color(0.78, 0.84, 0.96, 1.0))).darkened(0.08), 0.1))
    button.add_theme_stylebox_override("focus", _make_game_card_style(Color(card_def.get("accent", Color(0.78, 0.84, 0.96, 1.0))).lightened(0.08), 0.08))
    button.add_theme_color_override("font_color", Color(0.0, 0.0, 0.0, 0.0))
    button.add_theme_color_override("font_hover_color", Color(0.0, 0.0, 0.0, 0.0))
    button.add_theme_color_override("font_pressed_color", Color(0.0, 0.0, 0.0, 0.0))
    button.add_theme_color_override("font_focus_color", Color(0.0, 0.0, 0.0, 0.0))

    var margin := MarginContainer.new()
    margin.mouse_filter = Control.MOUSE_FILTER_IGNORE
    margin.anchor_right = 1.0
    margin.anchor_bottom = 1.0
    margin.offset_right = 0.0
    margin.offset_bottom = 0.0
    margin.add_theme_constant_override("margin_left", 12)
    margin.add_theme_constant_override("margin_top", 12)
    margin.add_theme_constant_override("margin_right", 12)
    margin.add_theme_constant_override("margin_bottom", 12)
    button.add_child(margin)

    var vbox := VBoxContainer.new()
    vbox.mouse_filter = Control.MOUSE_FILTER_IGNORE
    vbox.anchor_right = 1.0
    vbox.anchor_bottom = 1.0
    vbox.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    vbox.size_flags_vertical = Control.SIZE_EXPAND_FILL
    vbox.add_theme_constant_override("separation", 10)
    margin.add_child(vbox)

    var preview_panel := PanelContainer.new()
    preview_panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
    preview_panel.custom_minimum_size = Vector2(0.0, GAME_CARD_IMAGE_HEIGHT)
    preview_panel.clip_contents = true
    preview_panel.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    preview_panel.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
    var preview_bg_color := _get_game_card_preview_bg_color(game_id, card_def)
    preview_panel.add_theme_stylebox_override("panel", _make_preview_style(Color(card_def.get("accent", Color(0.78, 0.84, 0.96, 1.0))), preview_bg_color))
    if not preview_panel.resized.is_connected(_on_game_card_control_resized):
        preview_panel.resized.connect(_on_game_card_control_resized)
    vbox.add_child(preview_panel)

    var texture_rect := TextureRect.new()
    texture_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
    texture_rect.position = Vector2.ZERO
    texture_rect.size = Vector2(0.0, GAME_CARD_IMAGE_HEIGHT)
    texture_rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
    texture_rect.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT
    texture_rect.texture = _get_game_card_texture(game_id)
    preview_panel.add_child(texture_rect)

    var title := Label.new()
    title.mouse_filter = Control.MOUSE_FILTER_IGNORE
    title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    title.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    title.add_theme_font_size_override("font_size", GAME_CARD_TITLE_FONT_SIZE)
    title.add_theme_color_override("font_color", Color(0.98, 0.98, 0.99, 1.0))
    title.add_theme_constant_override("outline_size", 2)
    title.add_theme_color_override("font_outline_color", Color(0.05, 0.06, 0.08, 0.9))
    if game_id == Util.ACTIVE_GAME_ROW_DIVERS:
        var play_title_row := HBoxContainer.new()
        play_title_row.mouse_filter = Control.MOUSE_FILTER_IGNORE
        play_title_row.alignment = BoxContainer.ALIGNMENT_CENTER
        play_title_row.add_theme_constant_override("separation", 16)
        title.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
        title.autowrap_mode = TextServer.AUTOWRAP_OFF
        vbox.add_child(play_title_row)
        play_title_row.add_child(title)
        play_title_row.add_child(preload("res://Games/RowDivers/RowDiversUtilityGlyphs.gd").new())
    else:
        vbox.add_child(title)

    var detail := Label.new()
    detail.mouse_filter = Control.MOUSE_FILTER_IGNORE
    detail.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    detail.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    detail.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    detail.add_theme_font_size_override("font_size", GAME_CARD_DETAIL_FONT_SIZE)
    detail.add_theme_color_override("font_color", Color(0.82, 0.88, 0.95, 0.96))
    vbox.add_child(detail)

    button.set_meta("game_card_ready", true)
    button.set_meta("game_id", game_id)
    button.set_meta("card_preview_panel", preview_panel)
    button.set_meta("card_preview_texture", texture_rect)
    button.set_meta("card_title_label", title)
    button.set_meta("card_detail_label", detail)
    _ensure_game_card_lock_overlay(button)

    if _should_show_demo_lock_overlay(game_id):
        _set_game_card_lock(button, true, tr("LOCKED"))

    _queue_fit_game_cards()

func _ensure_game_card_lock_overlay(button: Button) -> void:
    if button == null or not is_instance_valid(button):
        return
    if button.has_meta("card_lock_band"):
        var existing_lock_band := button.get_meta("card_lock_band", null) as PanelContainer
        if existing_lock_band != null and is_instance_valid(existing_lock_band):
            button.move_child(existing_lock_band, button.get_child_count() - 1)
        return
    var lock_band := PanelContainer.new()
    lock_band.mouse_filter = Control.MOUSE_FILTER_IGNORE
    lock_band.anchor_left = 0.08
    lock_band.anchor_top = 0.36
    lock_band.anchor_right = 0.92
    lock_band.anchor_bottom = 0.64
    lock_band.offset_left = 0.0
    lock_band.offset_top = 0.0
    lock_band.offset_right = 0.0
    lock_band.offset_bottom = 0.0
    lock_band.rotation_degrees = -10.0
    lock_band.visible = false
    lock_band.add_theme_stylebox_override("panel", _make_demo_lock_band_style())
    button.add_child(lock_band)

    var lock_margin := MarginContainer.new()
    lock_margin.mouse_filter = Control.MOUSE_FILTER_IGNORE
    lock_margin.anchor_right = 1.0
    lock_margin.anchor_bottom = 1.0
    lock_margin.add_theme_constant_override("margin_left", 18)
    lock_margin.add_theme_constant_override("margin_top", 10)
    lock_margin.add_theme_constant_override("margin_right", 18)
    lock_margin.add_theme_constant_override("margin_bottom", 10)
    lock_band.add_child(lock_margin)

    var lock_label := Label.new()
    lock_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
    lock_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    lock_label.size_flags_vertical = Control.SIZE_EXPAND_FILL
    lock_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    lock_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
    lock_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    lock_label.add_theme_font_size_override("font_size", 26)
    lock_label.add_theme_constant_override("outline_size", 3)
    lock_label.add_theme_color_override("font_outline_color", Color(0.12, 0.02, 0.03, 0.95))
    lock_label.add_theme_color_override("font_color", Color(1.0, 0.94, 0.9, 1.0))
    lock_margin.add_child(lock_label)

    button.set_meta("card_lock_band", lock_band)
    button.set_meta("card_lock_label", lock_label)

func _set_game_card_lock(button: Button, locked: bool, text: String = "") -> void:
    if button == null or not is_instance_valid(button):
        return
    _ensure_game_card_lock_overlay(button)
    var lock_band := button.get_meta("card_lock_band", null) as PanelContainer
    var lock_label := button.get_meta("card_lock_label", null) as Label
    if lock_band != null and is_instance_valid(lock_band):
        lock_band.visible = locked
    if lock_label != null and is_instance_valid(lock_label):
        lock_label.text = text

func _refresh_game_card_layout() -> void:
    if game_cards_grid == null or not is_instance_valid(game_cards_grid):
        return
    var viewport_width: float = get_viewport_rect().size.x
    if _is_data_breach_inc_mode():
        game_cards_grid.columns = 1
        var normal_card_min_width: float = 360.0
        var full_width := normal_card_min_width * 3.0 + 18.0 * 2.0
        if open_pit_button != null and is_instance_valid(open_pit_button):
            open_pit_button.custom_minimum_size = Vector2(full_width, 278.0)
        for button in [mining_button, red_sky_button]:
            if button == null or not is_instance_valid(button):
                continue
            button.custom_minimum_size = Vector2(full_width, 312.0)
        _queue_fit_game_cards()
        return
    if _is_deepcore_launcher_mode():
        game_cards_grid.columns = 1
        var deepcore_width := 360.0 * 3.0 + 18.0 * 2.0
        if mining_button != null and is_instance_valid(mining_button):
            mining_button.custom_minimum_size = Vector2(deepcore_width, 384.0)
        _queue_fit_game_cards()
        return
    if _is_vanguard_launcher_mode():
        game_cards_grid.columns = 1
        var vanguard_width := 360.0 * 3.0 + 18.0 * 2.0
        if vanguard_button != null and is_instance_valid(vanguard_button):
            vanguard_button.custom_minimum_size = Vector2(vanguard_width, 768.0)
        _queue_fit_game_cards()
        return
    if _is_row_divers_launcher_mode():
        game_cards_grid.columns = 1
        if row_divers_free_aim_button != null and is_instance_valid(row_divers_free_aim_button):
            row_divers_free_aim_button.custom_minimum_size = Vector2(1116.0, 570.0)
        _queue_fit_game_cards()
        return
    game_cards_grid.columns = 3 if viewport_width >= 1340.0 else 2
    var card_min_width: float = 360.0 if game_cards_grid.columns >= 3 else 460.0
    var card_height: float = 368.0 if game_cards_grid.columns >= 3 else 408.0
    for button in [vanguard_button, mining_button, open_pit_button, red_sky_button, turkey_button, reel_button, combined_button, row_divers_button, row_divers_free_aim_button]:
        if button == null or not is_instance_valid(button):
            continue
        button.custom_minimum_size = Vector2(card_min_width, card_height)
    _queue_fit_game_cards()

func _refresh_launcher_panel_layout() -> void:
    if center_container == null or not is_instance_valid(center_container):
        return
    if launcher_panel == null or not is_instance_valid(launcher_panel):
        return
    var viewport_width: float = get_viewport_rect().size.x
    var available_width := maxf(
        viewport_width - SETTINGS_PANEL_LEFT_GUTTER - GAME_LAUNCHER_RIGHT_MARGIN,
        GAME_LAUNCHER_PANEL_MIN_WIDTH
    )
    center_container.offset_left = SETTINGS_PANEL_LEFT_GUTTER
    center_container.offset_right = -GAME_LAUNCHER_RIGHT_MARGIN
    launcher_panel.custom_minimum_size.x = clampf(
        available_width * GAME_LAUNCHER_PANEL_VIEWPORT_RATIO,
        GAME_LAUNCHER_PANEL_MIN_WIDTH,
        GAME_LAUNCHER_PANEL_MAX_WIDTH
    )

func _refresh_game_card_text(button: Button, game_id: String) -> void:
    if button == null or not is_instance_valid(button):
        return
    var card_def: Dictionary = _get_game_card_definition(game_id)
    var title := button.get_meta("card_title_label", null) as Label
    var detail := button.get_meta("card_detail_label", null) as Label
    if title != null and is_instance_valid(title):
        title.text = tr(str(card_def.get("title", game_id)))
    if detail != null and is_instance_valid(detail):
        detail.text = tr(str(card_def.get("detail", "")))
    if game_id == Util.ACTIVE_GAME_ROW_DIVERS:
        if title != null: title.text = "RAILWAY FURY"
        if detail != null:
            detail.text = tr("Aim and strafe. Weapons fire automatically. Dodge fire waves and collect loot.")
    _queue_fit_game_cards()

func _queue_fit_game_cards() -> void:
    if game_card_fit_queued:
        return
    game_card_fit_queued = true
    call_deferred("_fit_game_cards")

func _on_game_card_control_resized() -> void:
    _queue_fit_game_cards()

func _fit_game_cards() -> void:
    game_card_fit_queued = false
    for button in [vanguard_button, mining_button, open_pit_button, red_sky_button, turkey_button, reel_button, combined_button, row_divers_button, row_divers_free_aim_button]:
        _fit_game_card_content(button)

func _is_open_pit_launcher_available() -> bool:
    return _is_data_breach_inc_mode() or OS.has_feature("editor")

func _should_show_all_modes_in_build() -> bool:
    return bool(ProjectSettings.get_setting(SHOW_ALL_MODES_IN_BUILD_SETTING, false))

func _is_data_breach_inc_mode() -> bool:
    return bool(ProjectSettings.get_setting(DATA_BREACH_INC_MODE_SETTING, true))

func _is_row_divers_launcher_mode() -> bool:
    return not _is_data_breach_inc_mode() \
        and not _should_show_all_modes_in_build() \
        and str(ProjectSettings.get_setting(Util.ACTIVE_GAME_PROJECT_SETTING, "")) == Util.ACTIVE_GAME_ROW_DIVERS

func _is_deepcore_launcher_mode() -> bool:
    if _is_data_breach_inc_mode() or _should_show_all_modes_in_build():
        return false
    var configured_game := str(ProjectSettings.get_setting(Util.ACTIVE_GAME_PROJECT_SETTING, Util.ACTIVE_GAME_VANGUARD))
    return configured_game == Util.ACTIVE_GAME_MINING

func _is_vanguard_launcher_mode() -> bool:
    if _is_data_breach_inc_mode() or _should_show_all_modes_in_build():
        return false
    var configured_game := str(ProjectSettings.get_setting(Util.ACTIVE_GAME_PROJECT_SETTING, Util.ACTIVE_GAME_VANGUARD))
    return configured_game == Util.ACTIVE_GAME_VANGUARD

func _apply_data_breach_inc_launcher_mode() -> void:
    if not _is_data_breach_inc_mode():
        return
    for button in [vanguard_button, turkey_button, reel_button, combined_button]:
        if button == null or not is_instance_valid(button):
            continue
        button.visible = false
        button.disabled = true
    if open_pit_button != null and is_instance_valid(open_pit_button):
        open_pit_button.visible = true
        open_pit_button.disabled = false
        _set_game_card_lock(open_pit_button, false)
    _apply_countermeasure_launcher_card_state(mining_button, Util.ACTIVE_GAME_MINING)
    _apply_countermeasure_launcher_card_state(red_sky_button, Util.ACTIVE_GAME_RED_SKY)
    if currency_strip != null and is_instance_valid(currency_strip):
        currency_strip.visible = false

func _apply_vanguard_launcher_mode() -> void:
    if not _is_vanguard_launcher_mode():
        return
    for button in [mining_button, open_pit_button, red_sky_button, turkey_button, reel_button, combined_button]:
        if button == null or not is_instance_valid(button):
            continue
        button.visible = false
        button.disabled = true
    if vanguard_button != null and is_instance_valid(vanguard_button):
        vanguard_button.visible = true
        vanguard_button.disabled = false
        _set_game_card_lock(vanguard_button, false)
    if currency_strip != null and is_instance_valid(currency_strip):
        currency_strip.visible = false

func _apply_deepcore_launcher_mode() -> void:
    if not _is_deepcore_launcher_mode():
        return
    for button in [vanguard_button, open_pit_button, red_sky_button, turkey_button, reel_button, combined_button]:
        if button == null or not is_instance_valid(button):
            continue
        button.visible = false
        button.disabled = true
    if mining_button != null and is_instance_valid(mining_button):
        mining_button.visible = true
        mining_button.disabled = false
        _set_game_card_lock(mining_button, false)
    if currency_strip != null and is_instance_valid(currency_strip):
        currency_strip.visible = false

func _warm_deepcore_upgrade_screen() -> void:
    if not _is_deepcore_launcher_mode():
        return
    if SceneChanger == null or not SceneChanger.has_method("warm_scene"):
        return
    SceneChanger.warm_scene(Util.get_upgrade_scene_path())

func _apply_countermeasure_launcher_card_state(button: Button, game_id: String) -> void:
    if button == null or not is_instance_valid(button):
        return
    if not _is_data_breach_inc_mode():
        return
    var visible_on_launcher := _should_show_countermeasure_launcher_card(game_id)
    var locked := visible_on_launcher and not _has_countermeasure_full_game_unlock()
    button.visible = visible_on_launcher
    button.disabled = locked or not visible_on_launcher
    _set_game_card_lock(button, locked, tr(DATA_BREACH_LOCK_TEXT_KEY))

func _refresh_countermeasure_card_locks() -> void:
    if not _is_data_breach_inc_mode():
        return
    _apply_countermeasure_launcher_card_state(mining_button, Util.ACTIVE_GAME_MINING)
    _apply_countermeasure_launcher_card_state(red_sky_button, Util.ACTIVE_GAME_RED_SKY)

func _should_show_countermeasure_launcher_card(game_id: String) -> bool:
    return _has_countermeasure_full_game_unlock() or _has_countermeasure_been_encountered(game_id)

func _has_countermeasure_full_game_unlock() -> bool:
    var data: Dictionary = OPEN_PIT_PROGRESS_SCRIPT.load_data()
    var purchased: Array = data.get("purchased_core_upgrades", [])
    return purchased.has("countermeasure_suite")

func _has_countermeasure_been_encountered(game_id: String) -> bool:
    if game_id != Util.ACTIVE_GAME_MINING and game_id != Util.ACTIVE_GAME_RED_SKY:
        return false
    var data: Dictionary = OPEN_PIT_PROGRESS_SCRIPT.load_data()
    for field_name in ["core_defense_completed", "core_defense_warned"]:
        var core_states: Dictionary = data.get(field_name, {})
        for core_id_variant in core_states.keys():
            if not bool(core_states.get(core_id_variant, false)):
                continue
            if _get_countermeasure_game_for_core_id(int(str(core_id_variant))) == game_id:
                return true
    var pending: Dictionary = data.get("open_pit_defense_pending", {})
    if str(pending.get("game_id", "")) == game_id:
        return true
    return false

func _get_countermeasure_game_for_core_id(core_id: int) -> String:
    if core_id < 0:
        return ""
    var zone: int = OPEN_PIT_PLANET_DATA_SCRIPT.get_core_zone(core_id)
    var difficulty: int = clampi(zone + 1, 1, 4)
    return Util.ACTIVE_GAME_RED_SKY if difficulty % 2 == 1 else Util.ACTIVE_GAME_MINING

func _apply_open_pit_launcher_availability() -> void:
    if open_pit_button != null and is_instance_valid(open_pit_button):
        var is_open_pit_available: bool = _is_open_pit_launcher_available()
        open_pit_button.visible = is_open_pit_available
        open_pit_button.disabled = not is_open_pit_available
    _apply_data_breach_inc_launcher_mode()
    _apply_vanguard_launcher_mode()
    _apply_deepcore_launcher_mode()

func _fit_game_card_content(button: Button) -> void:
    if button == null or not is_instance_valid(button):
        return
    var preview_panel := button.get_meta("card_preview_panel", null) as PanelContainer
    var preview_texture := button.get_meta("card_preview_texture", null) as TextureRect
    var title := button.get_meta("card_title_label", null) as Label
    var detail := button.get_meta("card_detail_label", null) as Label
    if preview_panel == null or not is_instance_valid(preview_panel):
        return
    if preview_texture == null or not is_instance_valid(preview_texture):
        return
    if title == null or not is_instance_valid(title):
        return
    if detail == null or not is_instance_valid(detail):
        return

    var target_height := button.size.y if button.size.y > 0.0 else button.custom_minimum_size.y
    if target_height <= 0.0:
        return

    var preview_height := GAME_CARD_IMAGE_HEIGHT
    var title_font_size := GAME_CARD_TITLE_FONT_SIZE
    var detail_font_size := GAME_CARD_DETAIL_FONT_SIZE
    var available_content_height := target_height - 24.0
    var content_padding := 14.0
    var game_id := str(button.get_meta("game_id", ""))
    if game_id == Util.ACTIVE_GAME_ROW_DIVERS:
        content_padding += 20.0 # Utility glyphs share the title row.
    if _is_vanguard_launcher_mode() and game_id == Util.ACTIVE_GAME_VANGUARD:
        preview_height = maxf(preview_height, available_content_height - 110.0)
    elif _is_row_divers_launcher_mode() and game_id == Util.ACTIVE_GAME_ROW_DIVERS:
        preview_height = maxf(preview_height, available_content_height - 110.0)

    for _i in range(32):
        preview_panel.custom_minimum_size.y = preview_height
        preview_texture.custom_minimum_size.y = preview_height
        title.add_theme_font_size_override("font_size", title_font_size)
        detail.add_theme_font_size_override("font_size", detail_font_size)
        title.reset_size()
        detail.reset_size()

        var required_height := preview_height + title.get_combined_minimum_size().y + detail.get_combined_minimum_size().y + content_padding
        if required_height <= available_content_height:
            break
        if title_font_size > GAME_CARD_MIN_TITLE_FONT_SIZE:
            title_font_size -= 1
            continue
        if detail_font_size > GAME_CARD_MIN_DETAIL_FONT_SIZE:
            detail_font_size -= 1
            continue
        if preview_height > GAME_CARD_MIN_IMAGE_HEIGHT:
            preview_height = maxf(float(GAME_CARD_MIN_IMAGE_HEIGHT), preview_height - 8.0)
            continue
        break

    _layout_game_card_preview_texture(button, preview_height)

func _layout_game_card_preview_texture(button: Button, preview_height: float) -> void:
    var preview_panel := button.get_meta("card_preview_panel", null) as PanelContainer
    var preview_texture := button.get_meta("card_preview_texture", null) as TextureRect
    if preview_panel == null or not is_instance_valid(preview_panel):
        return
    if preview_texture == null or not is_instance_valid(preview_texture):
        return
    if preview_texture.texture == null:
        return

    var panel_width := preview_panel.size.x
    if panel_width <= 0.0:
        panel_width = preview_panel.get_combined_minimum_size().x
    if panel_width <= 0.0:
        panel_width = button.size.x - 24.0
    panel_width = maxf(panel_width, 1.0)

    var texture_size := preview_texture.texture.get_size()
    if texture_size.x <= 0.0 or texture_size.y <= 0.0:
        return

    var game_id := str(button.get_meta("game_id", ""))
    if game_id == Util.ACTIVE_GAME_ROW_DIVERS:
        preview_texture.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
        preview_texture.position = Vector2.ZERO
        preview_texture.size = Vector2(panel_width, preview_height)
        return
    var cover_scale := maxf(panel_width / texture_size.x, preview_height / texture_size.y)
    cover_scale *= _get_game_card_preview_zoom(game_id)
    var fitted_size := texture_size * cover_scale
    var overflow_y := maxf(fitted_size.y - preview_height, 0.0)
    var focus_y := clampf(_get_game_card_preview_focus_y(game_id), 0.0, 1.0)

    preview_texture.size = fitted_size
    preview_texture.position = Vector2(
        (panel_width - fitted_size.x) * 0.5,
        -overflow_y * focus_y
    )

func _get_game_card_preview_focus_y(game_id: String) -> float:
    match game_id:
        Util.ACTIVE_GAME_TURKEY, Util.ACTIVE_GAME_REEL_INTO_DARKNESS:
            return 0.2
        Util.ACTIVE_GAME_RED_SKY:
            return 0.15 if _is_data_breach_inc_mode() else 0.5
        Util.ACTIVE_GAME_OPEN_PIT:
            return DATA_BREACH_PREVIEW_FOCUS_Y
        _:
            return 0.5

func _get_game_card_preview_zoom(game_id: String) -> float:
    match game_id:
        Util.ACTIVE_GAME_OPEN_PIT:
            return DATA_BREACH_PREVIEW_ZOOM
        Util.ACTIVE_GAME_RED_SKY:
            return 0.77 if _is_data_breach_inc_mode() else 1.0
        _:
            return 1.0

func _get_game_card_preview_bg_color(game_id: String, card_def: Dictionary) -> Color:
    if game_id == Util.ACTIVE_GAME_RED_SKY and _is_data_breach_inc_mode():
        return Color(card_def.get("bg_top", Color(0.22, 0.05, 0.06, 1.0)))
    return Color(0.04, 0.05, 0.08, 1.0)

func _get_game_card_definition(game_id: String) -> Dictionary:
    match game_id:
        Util.ACTIVE_GAME_VANGUARD:
            return {
                "title": VANGUARD_BUTTON_TEXT,
                "detail": VANGUARD_LAUNCHER_DETAIL_KEY,
                "asset_rel_path": "1232x706maincap.png",
                "accent": Color(0.43, 0.68, 1.0, 1.0),
                "bg_top": Color(0.07, 0.11, 0.19, 1.0),
                "bg_bottom": Color(0.03, 0.05, 0.1, 1.0)
            }
        Util.ACTIVE_GAME_MINING:
            return {
                "title": MINING_BUTTON_TEXT,
                "detail": MINING_LAUNCHER_DETAIL_KEY,
                "asset_rel_path": "Mining/1232x706.png",
                "accent": Color(0.86, 0.69, 0.33, 1.0),
                "bg_top": Color(0.18, 0.12, 0.05, 1.0),
                "bg_bottom": Color(0.06, 0.04, 0.02, 1.0)
            }
        Util.ACTIVE_GAME_OPEN_PIT:
            return {
                "title": OPEN_PIT_BUTTON_TEXT,
                "detail": OPEN_PIT_LAUNCHER_DETAIL_KEY,
                "asset_rel_path": "OpenPitEmpire/launcher_preview.png",
                "accent": Color(0.32, 0.92, 0.78, 1.0),
                "bg_top": Color(0.03, 0.11, 0.13, 1.0),
                "bg_bottom": Color(0.01, 0.04, 0.06, 1.0)
            }
        Util.ACTIVE_GAME_RED_SKY:
            return {
                "title": RED_SKY_BUTTON_TEXT,
                "detail": RED_SKY_LAUNCHER_DETAIL_KEY,
                "asset_rel_path": "RedSky/titlecard with word no gemini star.png",
                "accent": Color(0.98, 0.62, 0.42, 1.0),
                "bg_top": Color(0.22, 0.05, 0.06, 1.0),
                "bg_bottom": Color(0.1, 0.02, 0.03, 1.0)
            }
        Util.ACTIVE_GAME_TURKEY:
            return {
                "title": TURKEY_BUTTON_TEXT,
                "detail": TURKEY_LAUNCHER_DETAIL_KEY,
                "asset_rel_path": "Turkey/Title card.png",
                "accent": Color(0.96, 0.84, 0.45, 1.0),
                "bg_top": Color(0.24, 0.1, 0.03, 1.0),
                "bg_bottom": Color(0.11, 0.04, 0.01, 1.0)
            }
        Util.ACTIVE_GAME_REEL_INTO_DARKNESS:
            return {
                "title": REEL_BUTTON_TEXT,
                "detail": REEL_LAUNCHER_DETAIL_KEY,
                "asset_rel_path": "Reel/reel title.png",
                "accent": Color(0.56, 0.84, 0.94, 1.0),
                "bg_top": Color(0.03, 0.08, 0.12, 1.0),
                "bg_bottom": Color(0.01, 0.03, 0.06, 1.0)
            }
        Util.ACTIVE_GAME_ROW_DIVERS:
            return {
                "title": "RAILWAY FURY",
                "detail": "A first person horde run. Upgrade your arsenal, then play.",
                "asset_rel_path": "",
                "accent": Color(0.83, 0.59, 0.28, 1.0),
                "bg_top": Color(0.16, 0.12, 0.09, 1.0),
                "bg_bottom": Color(0.04, 0.05, 0.07, 1.0)
            }
        Util.HIGH_LEVEL_MODE_ALL:
            return {
                "title": COMBINED_BUTTON_TEXT,
                "detail": "COMBINED_MODE_LAUNCHER_DESCRIPTION",
                "asset_rel_path": "Combined/combined title card centered.png",
                "accent": Color(0.55, 0.96, 0.58, 1.0),
                "bg_top": Color(0.08, 0.04, 0.1, 1.0),
                "bg_bottom": Color(0.02, 0.06, 0.09, 1.0)
            }
        _:
            return {
                "title": game_id,
                "detail": "",
                "asset_rel_path": "",
                "accent": Color(0.82, 0.86, 0.92, 1.0),
                "bg_top": Color(0.08, 0.1, 0.16, 1.0),
                "bg_bottom": Color(0.03, 0.05, 0.08, 1.0)
            }

func _get_game_card_texture(game_id: String) -> Texture2D:
    if game_card_texture_cache.has(game_id):
        return game_card_texture_cache[game_id] as Texture2D
    var card_def: Dictionary = _get_game_card_definition(game_id)
    var texture := _load_external_asset_texture(str(card_def.get("asset_rel_path", "")))
    if game_id == Util.ACTIVE_GAME_ROW_DIVERS:
        var row_art := "res://Games/RowDivers/Art/Illustrated/RailwayFuryGameplayCover.png"
        if ResourceLoader.exists(row_art):
            texture = load(row_art) as Texture2D
        elif FileAccess.file_exists(row_art):
            var image := Image.load_from_file(row_art)
            if image != null: texture = ImageTexture.create_from_image(image)
    if texture == null:
        texture = _build_fallback_game_card_texture(game_id)
    game_card_texture_cache[game_id] = texture
    return texture

func _load_external_asset_texture(relative_asset_path: String) -> Texture2D:
    if relative_asset_path.is_empty():
        return null
    # Shipped builds (especially Web) only bundle `res://`; `res://../assets` is editor-only.
    var res_path: String = "res://Core/Boot/game_capsules/%s" % relative_asset_path
    if ResourceLoader.exists(res_path):
        var shipped: Resource = load(res_path)
        if shipped is Texture2D:
            return shipped as Texture2D
    var absolute_path: String = ProjectSettings.globalize_path("res://../assets/%s" % relative_asset_path)
    if FileAccess.file_exists(absolute_path):
        var image := Image.new()
        if image.load(absolute_path) == OK:
            return ImageTexture.create_from_image(image)
    return null

func _build_fallback_game_card_texture(game_id: String) -> Texture2D:
    var card_def: Dictionary = _get_game_card_definition(game_id)
    var image := Image.create(720, 405, false, Image.FORMAT_RGBA8)
    var top_color: Color = card_def.get("bg_top", Color(0.08, 0.1, 0.16, 1.0))
    var bottom_color: Color = card_def.get("bg_bottom", Color(0.03, 0.05, 0.08, 1.0))
    var accent: Color = card_def.get("accent", Color(0.82, 0.86, 0.92, 1.0))
    for y in range(image.get_height()):
        var t: float = float(y) / max(float(image.get_height() - 1), 1.0)
        var row_color: Color = top_color.lerp(bottom_color, t)
        for x in range(image.get_width()):
            image.set_pixel(x, y, row_color)
    _fill_image_rect(image, Rect2i(0, image.get_height() - 84, image.get_width(), 84), Color(0.0, 0.0, 0.0, 0.22))
    _draw_image_circle(image, Vector2i(544, 132), 112, Color(accent.r, accent.g, accent.b, 0.8))
    _draw_image_circle(image, Vector2i(600, 164), 54, Color(1.0, 1.0, 1.0, 0.14))
    match game_id:
        Util.ACTIVE_GAME_VANGUARD:
            _fill_image_rect(image, Rect2i(64, 252, 220, 18), Color(0.72, 0.82, 1.0, 0.9))
            _fill_image_rect(image, Rect2i(94, 190, 160, 16), Color(0.92, 0.96, 1.0, 0.78))
            _draw_image_circle(image, Vector2i(170, 128), 66, Color(0.08, 0.09, 0.15, 1.0))
        Util.ACTIVE_GAME_MINING:
            _fill_image_rect(image, Rect2i(82, 118, 140, 196), Color(0.22, 0.18, 0.14, 1.0))
            _fill_image_rect(image, Rect2i(110, 84, 84, 40), Color(0.94, 0.74, 0.28, 1.0))
            _fill_image_rect(image, Rect2i(228, 206, 120, 12), Color(0.98, 0.88, 0.48, 0.92))
        Util.ACTIVE_GAME_OPEN_PIT:
            for grid_x in range(72, image.get_width() - 40, 72):
                _fill_image_rect(image, Rect2i(grid_x, 42, 2, image.get_height() - 116), Color(0.16, 0.78, 0.68, 0.18))
            for grid_y in range(56, image.get_height() - 72, 48):
                _fill_image_rect(image, Rect2i(36, grid_y, image.get_width() - 72, 2), Color(0.16, 0.78, 0.68, 0.16))
            _fill_image_rect(image, Rect2i(62, 86, image.get_width() - 124, 188), Color(0.02, 0.16, 0.18, 0.76))
            _fill_image_rect(image, Rect2i(92, 116, image.get_width() - 184, 128), Color(0.0, 0.05, 0.07, 0.88))
            _draw_image_circle(image, Vector2i(360, 180), 82, Color(0.06, 0.84, 0.66, 0.28))
            _draw_image_circle(image, Vector2i(360, 180), 44, Color(0.9, 0.18, 0.2, 0.9))
            _fill_image_rect(image, Rect2i(188, 176, 344, 8), Color(0.38, 1.0, 0.82, 0.76))
            _fill_image_rect(image, Rect2i(356, 66, 8, 244), Color(0.38, 1.0, 0.82, 0.58))
        Util.ACTIVE_GAME_OPEN_PIT_ORBIT:
            _draw_image_circle(image, Vector2i(530, 122), 88, Color(0.24, 0.78, 0.96, 0.82))
            _draw_image_circle(image, Vector2i(520, 122), 52, Color(0.03, 0.08, 0.16, 0.92))
            _fill_image_rect(image, Rect2i(52, 188, image.get_width() - 104, 118), Color(0.08, 0.18, 0.26, 0.95))
            _fill_image_rect(image, Rect2i(86, 226, image.get_width() - 172, 84), Color(0.18, 0.34, 0.42, 0.95))
            _fill_image_rect(image, Rect2i(196, 136, 180, 10), Color(0.78, 0.96, 1.0, 0.92))
        Util.ACTIVE_GAME_RED_SKY:
            _fill_image_rect(image, Rect2i(0, 286, image.get_width(), 64), Color(0.12, 0.04, 0.04, 0.95))
            _fill_image_rect(image, Rect2i(288, 206, 146, 76), Color(0.8, 0.22, 0.18, 1.0))
            _draw_image_circle(image, Vector2i(360, 184), 68, Color(0.97, 0.48, 0.24, 0.82))
        Util.ACTIVE_GAME_TURKEY:
            _fill_image_rect(image, Rect2i(130, 190, 180, 96), Color(0.52, 0.24, 0.1, 1.0))
            _draw_image_circle(image, Vector2i(220, 150), 54, Color(0.88, 0.46, 0.22, 1.0))
            _fill_image_rect(image, Rect2i(252, 122, 68, 24), Color(0.96, 0.74, 0.34, 1.0))
        Util.ACTIVE_GAME_REEL_INTO_DARKNESS:
            _fill_image_rect(image, Rect2i(0, 266, image.get_width(), 100), Color(0.02, 0.08, 0.12, 0.96))
            _fill_image_rect(image, Rect2i(176, 178, 10, 118), Color(0.78, 0.86, 0.92, 0.95))
            _draw_image_circle(image, Vector2i(184, 174), 22, Color(0.74, 0.9, 1.0, 1.0))
        Util.HIGH_LEVEL_MODE_ALL:
            _fill_image_rect(image, Rect2i(0, 286, image.get_width(), 64), Color(0.02, 0.08, 0.11, 0.94))
            _fill_image_rect(image, Rect2i(92, 206, 168, 76), Color(0.32, 0.2, 0.48, 0.9))
            _fill_image_rect(image, Rect2i(284, 178, 164, 98), Color(0.18, 0.16, 0.08, 0.92))
            _fill_image_rect(image, Rect2i(492, 154, 124, 108), Color(0.1, 0.18, 0.12, 0.92))
        _:
            _fill_image_rect(image, Rect2i(92, 212, 240, 72), accent)
    return ImageTexture.create_from_image(image)

func _make_game_card_style(border_color: Color, tint_amount: float) -> StyleBoxFlat:
    var style := StyleBoxFlat.new()
    style.bg_color = Color(0.07, 0.1, 0.14, 0.98).lerp(border_color.darkened(0.72), clampf(tint_amount, 0.0, 0.2))
    style.border_color = border_color
    style.set_border_width_all(2)
    style.corner_radius_top_left = 8
    style.corner_radius_top_right = 8
    style.corner_radius_bottom_left = 8
    style.corner_radius_bottom_right = 8
    style.shadow_size = 8
    style.shadow_color = Color(0.0, 0.0, 0.0, 0.25)
    style.content_margin_left = 0.0
    style.content_margin_top = 0.0
    style.content_margin_right = 0.0
    style.content_margin_bottom = 0.0
    return style

func _make_preview_style(border_color: Color, bg_color: Color = Color(0.04, 0.05, 0.08, 1.0)) -> StyleBoxFlat:
    var style := StyleBoxFlat.new()
    style.bg_color = bg_color
    style.border_color = border_color.lightened(0.08)
    style.set_border_width_all(1)
    style.corner_radius_top_left = 6
    style.corner_radius_top_right = 6
    style.corner_radius_bottom_left = 6
    style.corner_radius_bottom_right = 6
    style.shadow_size = 4
    style.shadow_color = Color(0.0, 0.0, 0.0, 0.18)
    return style

func _make_demo_lock_band_style() -> StyleBoxFlat:
    var style := StyleBoxFlat.new()
    style.bg_color = Color(0.76, 0.16, 0.14, 0.92)
    style.border_color = Color(1.0, 0.86, 0.66, 0.95)
    style.set_border_width_all(3)
    style.corner_radius_top_left = 10
    style.corner_radius_top_right = 10
    style.corner_radius_bottom_left = 10
    style.corner_radius_bottom_right = 10
    style.shadow_size = 8
    style.shadow_color = Color(0.0, 0.0, 0.0, 0.35)
    return style

func _should_show_demo_lock_overlay(game_id: String) -> bool:
    return false

func _setup_language_panel() -> void:
    if language_button != null and is_instance_valid(language_button):
        return

    language_button = Button.new()
    language_button.name = "LanguageButton"
    language_button.anchor_left = 0.0
    language_button.anchor_top = 0.0
    language_button.anchor_right = 0.0
    language_button.anchor_bottom = 1.0
    language_button.offset_left = 16.0
    language_button.offset_top = 16.0
    language_button.offset_right = LANGUAGE_BUTTON_WIDTH
    language_button.offset_bottom = -16.0
    language_button.focus_mode = Control.FOCUS_ALL
    language_button.text = ""
    language_button.add_theme_font_size_override("font_size", LANGUAGE_BUTTON_FONT_SIZE)
    language_button.pressed.connect(_on_language_button_pressed)
    _style_utility_button(language_button)
    add_child(language_button)

    var button_margin := MarginContainer.new()
    button_margin.mouse_filter = Control.MOUSE_FILTER_IGNORE
    button_margin.anchor_right = 1.0
    button_margin.anchor_bottom = 1.0
    button_margin.grow_horizontal = Control.GROW_DIRECTION_BOTH
    button_margin.grow_vertical = Control.GROW_DIRECTION_BOTH
    button_margin.add_theme_constant_override("margin_left", 10)
    button_margin.add_theme_constant_override("margin_top", 10)
    button_margin.add_theme_constant_override("margin_right", 10)
    button_margin.add_theme_constant_override("margin_bottom", 10)
    language_button.add_child(button_margin)

    var button_vbox := VBoxContainer.new()
    button_vbox.mouse_filter = Control.MOUSE_FILTER_IGNORE
    button_vbox.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    button_vbox.size_flags_vertical = Control.SIZE_EXPAND_FILL
    button_vbox.add_theme_constant_override("separation", 8)
    button_margin.add_child(button_vbox)

    language_button_title_label = Label.new()
    language_button_title_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
    language_button_title_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    language_button_title_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    language_button_title_label.add_theme_font_size_override("font_size", LANGUAGE_BUTTON_TITLE_FONT_SIZE)
    language_button_title_label.add_theme_color_override("font_color", Color(0.95, 0.97, 1.0, 1.0))
    button_vbox.add_child(language_button_title_label)

    language_button_selected_header_label = Label.new()
    language_button_selected_header_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
    language_button_selected_header_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    language_button_selected_header_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    language_button_selected_header_label.add_theme_font_size_override("font_size", LANGUAGE_BUTTON_SELECTED_FONT_SIZE)
    language_button_selected_header_label.add_theme_color_override("font_color", Color(0.82, 0.88, 0.95, 0.96))
    button_vbox.add_child(language_button_selected_header_label)

    var selected_row := HBoxContainer.new()
    selected_row.mouse_filter = Control.MOUSE_FILTER_IGNORE
    selected_row.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    selected_row.alignment = BoxContainer.ALIGNMENT_CENTER
    selected_row.add_theme_constant_override("separation", 12)
    button_vbox.add_child(selected_row)

    language_button_selected_flag = TextureRect.new()
    language_button_selected_flag.mouse_filter = Control.MOUSE_FILTER_IGNORE
    language_button_selected_flag.custom_minimum_size = Vector2(LANGUAGE_BUTTON_ROW_FLAG_WIDTH, LANGUAGE_BUTTON_ROW_FLAG_HEIGHT)
    language_button_selected_flag.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
    language_button_selected_flag.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
    selected_row.add_child(language_button_selected_flag)

    language_button_selected_value_label = Label.new()
    language_button_selected_value_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
    language_button_selected_value_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    language_button_selected_value_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
    language_button_selected_value_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    language_button_selected_value_label.add_theme_font_size_override("font_size", LANGUAGE_BUTTON_SELECTED_FONT_SIZE)
    language_button_selected_value_label.add_theme_color_override("font_color", Color(0.95, 0.97, 1.0, 1.0))
    selected_row.add_child(language_button_selected_value_label)

    var separator := HSeparator.new()
    separator.mouse_filter = Control.MOUSE_FILTER_IGNORE
    button_vbox.add_child(separator)

    var scroll := ScrollContainer.new()
    scroll.mouse_filter = Control.MOUSE_FILTER_IGNORE
    scroll.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
    button_vbox.add_child(scroll)

    language_button_preview_list = VBoxContainer.new()
    language_button_preview_list.mouse_filter = Control.MOUSE_FILTER_IGNORE
    language_button_preview_list.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    language_button_preview_list.add_theme_constant_override("separation", LANGUAGE_LEFTBAR_LIST_VSEP)
    scroll.add_child(language_button_preview_list)

    language_panel = PanelContainer.new()
    language_panel.name = "LanguagePanel"
    language_panel.anchor_left = 0.0
    language_panel.anchor_top = 0.0
    language_panel.anchor_right = 1.0
    language_panel.anchor_bottom = 1.0
    language_panel.offset_left = 16.0
    language_panel.offset_top = 16.0
    language_panel.offset_right = -16.0
    language_panel.offset_bottom = -96.0 if Util.is_row_divers_game_active() else -16.0
    language_panel.visible = false
    language_panel.mouse_filter = Control.MOUSE_FILTER_STOP
    _style_utility_panel(language_panel)
    add_child(language_panel)

    var margin := MarginContainer.new()
    margin.add_theme_constant_override("margin_left", 18)
    margin.add_theme_constant_override("margin_top", 18)
    margin.add_theme_constant_override("margin_right", 18)
    margin.add_theme_constant_override("margin_bottom", 18)
    language_panel.add_child(margin)

    var vbox := VBoxContainer.new()
    vbox.add_theme_constant_override("separation", 16)
    vbox.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    vbox.size_flags_vertical = Control.SIZE_EXPAND_FILL
    margin.add_child(vbox)

    language_title_label = Label.new()
    language_title_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    language_title_label.add_theme_font_size_override("font_size", 42)
    vbox.add_child(language_title_label)

    language_list_container = GridContainer.new()
    language_list_container.columns = LANGUAGE_PANEL_COLUMNS
    language_list_container.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    language_list_container.size_flags_vertical = Control.SIZE_EXPAND_FILL
    language_list_container.add_theme_constant_override("h_separation", 12)
    language_list_container.add_theme_constant_override("v_separation", 10)
    var language_scroll := ScrollContainer.new()
    language_scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
    vbox.add_child(language_scroll)
    language_scroll.add_child(language_list_container)

    language_close_button = Button.new()
    language_close_button.name = "LanguageCloseButton"
    language_close_button.focus_mode = Control.FOCUS_ALL
    language_close_button.custom_minimum_size = Vector2(0, 80)
    language_close_button.add_theme_font_size_override("font_size", 30)
    language_close_button.pressed.connect(_hide_language_panel)
    _style_utility_button(language_close_button)
    vbox.add_child(language_close_button)

func _rebuild_language_buttons() -> void:
    if language_list_container == null or not is_instance_valid(language_list_container):
        return

    for child in language_list_container.get_children():
        child.queue_free()

    for locale_code: String in SaveHandler.available_locales().keys():
        var button := Button.new()
        button.text = str(SaveHandler.supported_locales[locale_code])
        button.icon = _get_flag_texture_for_locale(locale_code)
        button.custom_minimum_size = Vector2(0, LANGUAGE_ENTRY_HEIGHT)
        button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
        button.focus_mode = Control.FOCUS_ALL
        button.disabled = locale_code == SaveHandler.locale
        button.alignment = HORIZONTAL_ALIGNMENT_LEFT
        button.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
        button.add_theme_font_size_override("font_size", LANGUAGE_ENTRY_FONT_SIZE)
        button.pressed.connect(_on_language_selected.bind(locale_code))
        _style_utility_button(button)
        language_list_container.add_child(button)

func _rebuild_language_button_preview() -> void:
    if language_button_preview_list == null or not is_instance_valid(language_button_preview_list):
        return

    for child in language_button_preview_list.get_children():
        child.queue_free()

    for locale_code: String in SaveHandler.available_locales().keys():
        var row := HBoxContainer.new()
        row.mouse_filter = Control.MOUSE_FILTER_IGNORE
        row.size_flags_horizontal = Control.SIZE_EXPAND_FILL
        row.add_theme_constant_override("separation", LANGUAGE_LEFTBAR_LIST_ROW_SEP)
        language_button_preview_list.add_child(row)

        var flag := TextureRect.new()
        flag.mouse_filter = Control.MOUSE_FILTER_IGNORE
        flag.custom_minimum_size = Vector2(LANGUAGE_LEFTBAR_LIST_FLAG_WIDTH, LANGUAGE_LEFTBAR_LIST_FLAG_HEIGHT)
        flag.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
        flag.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
        flag.texture = _get_flag_texture_for_locale(locale_code)
        row.add_child(flag)

        var label := Label.new()
        label.mouse_filter = Control.MOUSE_FILTER_IGNORE
        label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
        label.text = str(SaveHandler.supported_locales[locale_code])
        label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
        label.add_theme_font_size_override("font_size", LANGUAGE_BUTTON_LIST_FONT_SIZE)
        label.add_theme_color_override("font_color", Color(0.95, 0.97, 1.0, 1.0))
        label.modulate = Color(1.0, 1.0, 1.0, 1.0) if locale_code == SaveHandler.locale else Color(0.86, 0.9, 0.96, 0.95)
        row.add_child(label)

func _setup_background_fx() -> void:
    if background_particles_root != null and is_instance_valid(background_particles_root):
        return
    if background_rect != null and is_instance_valid(background_rect):
        background_rect.color = MENU_NEUTRAL_BG

    background_particles_root = Node2D.new()
    background_particles_root.name = "BackgroundParticles"
    add_child(background_particles_root)
    if background_rect != null and is_instance_valid(background_rect):
        move_child(background_particles_root, get_children().find(background_rect) + 1)

    background_particles_light = _create_background_particles_node("BackgroundParticlesLight")
    background_particles_dark = _create_background_particles_node("BackgroundParticlesDark")
    background_particles_root.add_child(background_particles_light)
    background_particles_root.add_child(background_particles_dark)
    _layout_background_fx()

func _create_background_particles_node(node_name: String) -> GPUParticles2D:
    var particles := GPUParticles2D.new()
    particles.name = node_name
    particles.amount = 64
    particles.texture = STAR_TEXTURE
    particles.lifetime = 5.0
    particles.preprocess = 10.0
    particles.randomness = 0.5
    particles.process_material = BACKGROUND_PARTICLE_MATERIAL
    particles.emitting = true
    return particles

func _layout_background_fx() -> void:
    if background_particles_root == null or not is_instance_valid(background_particles_root):
        return
    var center := get_viewport_rect().size * 0.5
    background_particles_root.position = center
    if background_particles_light != null and is_instance_valid(background_particles_light):
        background_particles_light.position = Vector2.ZERO
    if background_particles_dark != null and is_instance_valid(background_particles_dark):
        background_particles_dark.position = Vector2.ZERO

func _on_game_button_hovered(game_id: String) -> void:
    if last_hovered_game_id != game_id:
        last_hovered_game_id = game_id
        _play_game_card_hover_sound()
    var hovered_button := _get_game_button_for_id(game_id)
    _animate_game_card(hovered_button, true)
    _apply_background_palette(_get_background_palette_for_game(game_id), true)

func _on_game_button_unhovered(button: Button) -> void:
    _animate_game_card(button, false)

func _play_game_card_hover_sound() -> void:
    if AudioManager == null:
        return
    AudioManager.create_audio(
        SoundEffectSettings.SOUND_EFFECT_TYPE.TECH_TREE_NODE_HOVER,
        GAME_CARD_HOVER_VOLUME_DB_OFFSET
    )

func _animate_game_card(button: Button, is_hovered: bool) -> void:
    if button == null or not is_instance_valid(button):
        return
    button.pivot_offset = button.size * 0.5
    var existing_tween: Tween = null
    if button.has_meta("card_hover_tween"):
        existing_tween = button.get_meta("card_hover_tween") as Tween
    if existing_tween != null and existing_tween.is_running():
        existing_tween.kill()
    var tween := create_tween()
    button.set_meta("card_hover_tween", tween)
    if is_hovered:
        tween.set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_BACK)
        tween.tween_property(button, "scale", Vector2.ONE * GAME_CARD_HOVER_SCALE, GAME_CARD_HOVER_DURATION)
        tween.parallel().tween_property(button, "rotation_degrees", _get_game_card_hover_rotation(button), GAME_CARD_HOVER_DURATION)
        tween.set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_SINE)
        tween.tween_property(button, "scale", Vector2.ONE, GAME_CARD_RESET_DURATION)
        tween.parallel().tween_property(button, "rotation_degrees", 0.0, GAME_CARD_RESET_DURATION)
        return
    tween.set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_SINE)
    tween.tween_property(button, "scale", Vector2.ONE, GAME_CARD_RESET_DURATION)
    tween.parallel().tween_property(button, "rotation_degrees", 0.0, GAME_CARD_RESET_DURATION)

func _get_game_card_hover_rotation(button: Button) -> float:
    if button == null or not is_instance_valid(button):
        return 0.0
    var game_id := str(button.get_meta("game_id", ""))
    match game_id:
        Util.ACTIVE_GAME_MINING:
            return -2.0
        Util.ACTIVE_GAME_OPEN_PIT:
            return -1.2
        Util.ACTIVE_GAME_RED_SKY:
            return 2.2
        Util.ACTIVE_GAME_TURKEY:
            return -1.8
        Util.ACTIVE_GAME_ROW_DIVERS:
            return 1.2
        Util.ACTIVE_GAME_REEL_INTO_DARKNESS:
            return 1.8
        Util.HIGH_LEVEL_MODE_ALL:
            return -1.2
        _:
            return -1.6

func _get_game_button_for_id(game_id: String) -> Button:
    match game_id:
        Util.ACTIVE_GAME_ROW_DIVERS:
            return row_divers_button
        Util.ACTIVE_GAME_VANGUARD:
            return vanguard_button
        Util.ACTIVE_GAME_MINING:
            return mining_button
        Util.ACTIVE_GAME_OPEN_PIT:
            return open_pit_button
        Util.ACTIVE_GAME_RED_SKY:
            return red_sky_button
        Util.ACTIVE_GAME_TURKEY:
            return turkey_button
        Util.ACTIVE_GAME_REEL_INTO_DARKNESS:
            return reel_button
        Util.HIGH_LEVEL_MODE_ALL:
            return combined_button
        _:
            return null

func _get_background_palette_for_game(game_id: String) -> Dictionary:
    var default_palette := _get_default_background_palette()
    match game_id:
        Util.ACTIVE_GAME_MINING:
            return {
                "bg": Color(0.13, 0.1, 0.08, 1.0),
                "light": Color(0.72, 0.55, 0.22, 0.65),
                "dark": Color(0.28, 0.18, 0.1, 0.55)
            }
        Util.ACTIVE_GAME_OPEN_PIT:
            return {
                "bg": Color(0.16, 0.11, 0.06, 1.0),
                "light": Color(0.86, 0.62, 0.18, 0.58),
                "dark": Color(0.34, 0.2, 0.08, 0.56)
            }
        Util.ACTIVE_GAME_RED_SKY:
            return {
                "bg": Color(0.19, 0.095, 0.085, 1.0),
                "light": Color(0.81, 0.39, 0.24, 0.64),
                "dark": Color(0.36, 0.135, 0.095, 0.6)
            }
        Util.ACTIVE_GAME_TURKEY:
            return {
                "bg": Color(0.04, 0.04, 0.045, 1.0),
                "light": Color(0.62, 0.52, 0.28, 0.48),
                "dark": Color(0.12, 0.12, 0.13, 0.56)
            }
        Util.ACTIVE_GAME_REEL_INTO_DARKNESS:
            return {
                "bg": Color(0.05, 0.11, 0.16, 1.0),
                "light": Color(0.37, 0.7, 0.84, 0.62),
                "dark": Color(0.02, 0.07, 0.12, 0.58)
            }
        Util.HIGH_LEVEL_MODE_ALL:
            return {
                "bg": Color(0.08, 0.05, 0.09, 1.0),
                "light": Color(0.42, 0.92, 0.5, 0.58),
                "dark": Color(0.09, 0.18, 0.14, 0.56)
            }
        Util.ACTIVE_GAME_VANGUARD:
            return default_palette
        _:
            return default_palette

func _get_default_background_palette() -> Dictionary:
    var bg_color := MENU_NEUTRAL_BG
    if Refs != null and Refs.pallet != null:
        bg_color = Refs.pallet.background
    var light_color := bg_color
    light_color.v *= 1.05
    light_color.a = 0.65
    var dark_color := bg_color
    dark_color.v *= 0.95
    dark_color.a = 0.55
    return {
        "bg": bg_color,
        "light": light_color,
        "dark": dark_color
    }

func _apply_background_palette(palette: Dictionary, should_tween: bool) -> void:
    if background_rect == null or not is_instance_valid(background_rect):
        return
    var bg_color: Color = palette.get("bg", MENU_NEUTRAL_BG)
    var light_color: Color = palette.get("light", Color(0.16, 0.2, 0.3, 0.62))
    var dark_color: Color = palette.get("dark", Color(0.04, 0.06, 0.1, 0.56))
    if background_color_tween != null and background_color_tween.is_running():
        background_color_tween.kill()
    if not should_tween:
        background_rect.color = bg_color
        if background_particles_light != null and is_instance_valid(background_particles_light):
            background_particles_light.modulate = light_color
        if background_particles_dark != null and is_instance_valid(background_particles_dark):
            background_particles_dark.modulate = dark_color
        return
    background_color_tween = create_tween().set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
    background_color_tween.tween_property(background_rect, "color", bg_color, BACKGROUND_TWEEN_DURATION)
    if background_particles_light != null and is_instance_valid(background_particles_light):
        background_color_tween.parallel().tween_property(background_particles_light, "modulate", light_color, BACKGROUND_TWEEN_DURATION)
    if background_particles_dark != null and is_instance_valid(background_particles_dark):
        background_color_tween.parallel().tween_property(background_particles_dark, "modulate", dark_color, BACKGROUND_TWEEN_DURATION)

func _get_flag_texture_for_locale(locale_code: String) -> Texture2D:
    if language_flag_cache.has(locale_code):
        return language_flag_cache[locale_code] as Texture2D
    var texture := _build_flag_texture(locale_code)
    language_flag_cache[locale_code] = texture
    return texture

func _build_flag_texture(locale_code: String) -> Texture2D:
    var image := Image.create(FLAG_ICON_WIDTH, FLAG_ICON_HEIGHT, false, Image.FORMAT_RGBA8)
    image.fill(Color(0.12, 0.12, 0.14, 1.0))

    match locale_code:
        "en":
            _draw_horizontal_flag(image, [Color(0.7, 0.12, 0.14, 1.0), Color(0.95, 0.95, 0.95, 1.0), Color(0.7, 0.12, 0.14, 1.0), Color(0.95, 0.95, 0.95, 1.0), Color(0.7, 0.12, 0.14, 1.0), Color(0.95, 0.95, 0.95, 1.0), Color(0.7, 0.12, 0.14, 1.0)])
            _fill_image_rect(image, Rect2i(0, 0, 12, 10), Color(0.14, 0.22, 0.52, 1.0))
        "es":
            _draw_horizontal_flag(image, [Color(0.71, 0.08, 0.12, 1.0), Color(0.95, 0.8, 0.16, 1.0), Color(0.95, 0.8, 0.16, 1.0), Color(0.71, 0.08, 0.12, 1.0)])
        "de":
            _draw_horizontal_flag(image, [Color(0.08, 0.08, 0.08, 1.0), Color(0.74, 0.08, 0.12, 1.0), Color(0.92, 0.76, 0.12, 1.0)])
        "pt":
            _draw_vertical_flag(image, [Color(0.07, 0.45, 0.2, 1.0), Color(0.8, 0.12, 0.14, 1.0)], [2, 3])
        "fr":
            _draw_vertical_flag(image, [Color(0.14, 0.24, 0.72, 1.0), Color(0.96, 0.96, 0.96, 1.0), Color(0.83, 0.12, 0.16, 1.0)])
        "it":
            _draw_vertical_flag(image, [Color(0.05, 0.56, 0.24, 1.0), Color(0.96, 0.96, 0.96, 1.0), Color(0.83, 0.12, 0.16, 1.0)])
        "zh":
            image.fill(Color(0.82, 0.08, 0.12, 1.0))
            _fill_image_rect(image, Rect2i(4, 4, 5, 5), Color(0.98, 0.84, 0.18, 1.0))
        "ja":
            image.fill(Color(0.96, 0.96, 0.96, 1.0))
            _draw_circle(image, Vector2i(FLAG_ICON_WIDTH / 2, FLAG_ICON_HEIGHT / 2), 5, Color(0.8, 0.12, 0.16, 1.0))
        "ko":
            image.fill(Color(0.96, 0.96, 0.96, 1.0))
            _fill_image_rect(image, Rect2i(10, 4, 8, 5), Color(0.81, 0.14, 0.18, 1.0))
            _fill_image_rect(image, Rect2i(10, 9, 8, 5), Color(0.16, 0.3, 0.72, 1.0))
        "ru":
            _draw_horizontal_flag(image, [Color(0.96, 0.96, 0.96, 1.0), Color(0.14, 0.3, 0.75, 1.0), Color(0.78, 0.12, 0.18, 1.0)])
        "pl":
            _draw_horizontal_flag(image, [Color(0.96, 0.96, 0.96, 1.0), Color(0.84, 0.18, 0.26, 1.0)])
        "tr":
            image.fill(Color(0.79, 0.07, 0.12, 1.0))
            _draw_circle(image, Vector2i(11, 9), 5, Color(0.96, 0.96, 0.96, 1.0))
            _draw_circle(image, Vector2i(13, 9), 4, Color(0.79, 0.07, 0.12, 1.0))
            _fill_image_rect(image, Rect2i(18, 7, 3, 3), Color(0.96, 0.96, 0.96, 1.0))
        "th":
            _draw_horizontal_flag(image, [Color(0.72, 0.12, 0.16, 1.0), Color(0.96, 0.96, 0.96, 1.0), Color(0.14, 0.2, 0.54, 1.0), Color(0.14, 0.2, 0.54, 1.0), Color(0.96, 0.96, 0.96, 1.0), Color(0.72, 0.12, 0.16, 1.0)])
        "id":
            _draw_horizontal_flag(image, [Color(0.82, 0.12, 0.16, 1.0), Color(0.96, 0.96, 0.96, 1.0)])
        "cs":
            _draw_horizontal_flag(image, [Color(0.96, 0.96, 0.96, 1.0), Color(0.8, 0.14, 0.18, 1.0)])
            _draw_left_triangle(image, Color(0.14, 0.28, 0.7, 1.0))
        "ca":
            _draw_vertical_flag(image, [Color(0.14, 0.26, 0.7, 1.0), Color(0.96, 0.84, 0.18, 1.0), Color(0.82, 0.14, 0.16, 1.0)])
        "vi":
            image.fill(Color(0.82, 0.08, 0.12, 1.0))
            _fill_image_rect(image, Rect2i(11, 7, 6, 4), Color(0.98, 0.84, 0.18, 1.0))
        _:
            _draw_horizontal_flag(image, [Color(0.28, 0.34, 0.62, 1.0), Color(0.9, 0.9, 0.94, 1.0), Color(0.86, 0.28, 0.32, 1.0)])

    return ImageTexture.create_from_image(image)

func _draw_horizontal_flag(image: Image, colors: Array[Color]) -> void:
    var stripe_count: int = max(colors.size(), 1)
    var y := 0
    for stripe_index in range(stripe_count):
        var next_y: int = int(round(float(FLAG_ICON_HEIGHT) * float(stripe_index + 1) / float(stripe_count)))
        _fill_image_rect(image, Rect2i(0, y, FLAG_ICON_WIDTH, max(1, next_y - y)), colors[stripe_index])
        y = next_y

func _draw_vertical_flag(image: Image, colors: Array[Color], weights: Array[int] = []) -> void:
    var total_weight := 0
    if weights.is_empty():
        total_weight = colors.size()
    else:
        for weight in weights:
            total_weight += max(weight, 1)
    var current_weight := 0
    for stripe_index in range(colors.size()):
        var weight: int = 1 if weights.is_empty() else max(int(weights[stripe_index]), 1)
        var start_x: int = int(round(float(FLAG_ICON_WIDTH) * float(current_weight) / float(total_weight)))
        current_weight += weight
        var next_x: int = int(round(float(FLAG_ICON_WIDTH) * float(current_weight) / float(total_weight)))
        _fill_image_rect(image, Rect2i(start_x, 0, max(1, next_x - start_x), FLAG_ICON_HEIGHT), colors[stripe_index])

func _draw_circle(image: Image, center: Vector2i, radius: int, color: Color) -> void:
    var radius_sq: int = radius * radius
    for y in range(max(center.y - radius, 0), min(center.y + radius + 1, image.get_height())):
        for x in range(max(center.x - radius, 0), min(center.x + radius + 1, image.get_width())):
            var dx: int = x - center.x
            var dy: int = y - center.y
            if dx * dx + dy * dy <= radius_sq:
                image.set_pixel(x, y, color)

func _draw_image_circle(image: Image, center: Vector2i, radius: int, color: Color) -> void:
    _draw_circle(image, center, radius, color)

func _draw_left_triangle(image: Image, color: Color) -> void:
    for x in range(image.get_width() / 2):
        var half_height: float = float(image.get_height()) * (1.0 - float(x) / max(float(image.get_width() / 2), 1.0)) * 0.5
        var center_y: float = float(image.get_height() - 1) * 0.5
        var top: int = int(floor(center_y - half_height))
        var bottom: int = int(ceil(center_y + half_height))
        for y in range(max(top, 0), min(bottom + 1, image.get_height())):
            image.set_pixel(x, y, color)

func _fill_image_rect(image: Image, rect: Rect2i, color: Color) -> void:
    var start_x: int = clampi(rect.position.x, 0, image.get_width())
    var start_y: int = clampi(rect.position.y, 0, image.get_height())
    var end_x: int = clampi(rect.position.x + rect.size.x, 0, image.get_width())
    var end_y: int = clampi(rect.position.y + rect.size.y, 0, image.get_height())
    for y in range(start_y, end_y):
        for x in range(start_x, end_x):
            image.set_pixel(x, y, color)

func _on_settings_button_pressed() -> void:
    if reset_all_meta_progress_dialog != null and is_instance_valid(reset_all_meta_progress_dialog):
        reset_all_meta_progress_dialog.hide()
    _hide_language_panel()
    if settings_content != null and is_instance_valid(settings_content):
        settings_content.show_screen()
        settings_content.refresh_from_save()
    if settings_panel != null and is_instance_valid(settings_panel):
        settings_panel.show()

func _hide_settings_panel() -> void:
    if settings_panel != null and is_instance_valid(settings_panel):
        settings_panel.hide()

func _is_settings_panel_open() -> bool:
    return settings_panel != null and is_instance_valid(settings_panel) and settings_panel.visible

func _on_settings_quit_pressed() -> void:
    _hide_settings_panel()
    if SteamHandler != null and SteamHandler.has_method("request_app_quit"):
        SteamHandler.request_app_quit()
        return
    get_tree().quit()

func _on_language_button_pressed() -> void:
    if reset_all_meta_progress_dialog != null and is_instance_valid(reset_all_meta_progress_dialog):
        reset_all_meta_progress_dialog.hide()
    _hide_settings_panel()
    if language_panel != null and is_instance_valid(language_panel):
        language_panel.show()

func _hide_language_panel() -> void:
    if language_panel != null and is_instance_valid(language_panel):
        language_panel.hide()

func _is_language_panel_open() -> bool:
    return language_panel != null and is_instance_valid(language_panel) and language_panel.visible

func _on_language_selected(locale_code: String) -> void:
    SaveHandler.update_locale(locale_code)
    SaveHandler.update_has_shown_pick_locale_first_time(true)
    if settings_content != null and is_instance_valid(settings_content):
        settings_content.refresh_from_save()
    _hide_language_panel()
    _refresh_text()

func _on_reset_all_meta_progress_pressed() -> void:
    _hide_settings_panel()
    _hide_language_panel()
    if reset_all_meta_progress_dialog != null and is_instance_valid(reset_all_meta_progress_dialog):
        reset_all_meta_progress_dialog.popup_centered(Vector2i(760, 0))

func _on_reset_all_meta_progress_confirmed() -> void:
    SaveHandler.reset_all_meta_progress()
    _refresh_currency_strip()
    _refresh_reset_all_meta_progress_visibility()

func _style_utility_button(button: Button) -> void:
    if button == null:
        return
    var normal := StyleBoxFlat.new()
    normal.bg_color = Color(0.08, 0.1, 0.16, 0.96)
    normal.border_color = Color(0.88, 0.92, 1.0, 1.0)
    normal.border_width_left = 2
    normal.border_width_top = 2
    normal.border_width_right = 2
    normal.border_width_bottom = 2
    normal.corner_radius_top_left = 4
    normal.corner_radius_top_right = 4
    normal.corner_radius_bottom_left = 4
    normal.corner_radius_bottom_right = 4
    var hover := normal.duplicate(true)
    hover.bg_color = Color(0.14, 0.18, 0.26, 0.98)
    button.add_theme_stylebox_override("normal", normal)
    button.add_theme_stylebox_override("hover", hover)
    button.add_theme_stylebox_override("pressed", hover)
    if AudioManager != null and AudioManager.has_method("connect_hover_sound"):
        AudioManager.connect_hover_sound(button)

func _style_utility_panel(panel: PanelContainer) -> void:
    if panel == null:
        return
    var box := StyleBoxFlat.new()
    box.bg_color = Color(0.04, 0.06, 0.1, 0.98)
    box.border_color = Color(0.88, 0.92, 1.0, 1.0)
    box.border_width_left = 2
    box.border_width_top = 2
    box.border_width_right = 2
    box.border_width_bottom = 2
    box.corner_radius_top_left = 6
    box.corner_radius_top_right = 6
    box.corner_radius_bottom_left = 6
    box.corner_radius_bottom_right = 6
    panel.add_theme_stylebox_override("panel", box)

func _setup_row_divers_button() -> void:
    if not Util.is_row_divers_game_active():
        return
    if game_cards_grid == null or not is_instance_valid(game_cards_grid):
        return
    row_divers_free_aim_button = Button.new()
    row_divers_free_aim_button.name = "RailwayFuryButton"
    game_cards_grid.add_child(row_divers_free_aim_button)
    _decorate_game_button(row_divers_free_aim_button, Util.ACTIVE_GAME_ROW_DIVERS)
    row_divers_free_aim_button.pressed.connect(_on_row_divers_button_pressed)
    _refresh_game_card_text(row_divers_free_aim_button, Util.ACTIVE_GAME_ROW_DIVERS)
    var version_label = Label.new()
    version_label.name = "RailwayVersion"
    version_label.text = "v" + str(ProjectSettings.get_setting("application/config/version", "0.1"))
    version_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
    version_label.add_theme_font_size_override("font_size", 22)
    version_label.add_theme_color_override("font_color", Color("a4b3c2"))
    add_child(version_label)
    version_label.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_RIGHT)
    version_label.offset_left = -140.0
    version_label.offset_top = -52.0
    version_label.offset_right = -24.0
    version_label.offset_bottom = -20.0
    version_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
    if preload("res://Games/RowDivers/RowDiversDemo.gd").enabled():
        row_divers_wishlist_button = preload("res://Games/RowDivers/RowDiversWishlist.gd").make_button()
        game_cards_grid.get_parent().add_child(row_divers_wishlist_button)
        game_cards_grid.get_parent().move_child(row_divers_wishlist_button, game_cards_grid.get_index() + 1)
    for button in [vanguard_button, mining_button, open_pit_button, red_sky_button, turkey_button, reel_button, combined_button]:
        if button != null and is_instance_valid(button):
            button.hide()
            button.disabled = true
    if currency_strip != null and is_instance_valid(currency_strip):
        currency_strip.hide()
    if title_label != null:
        title_label.text = "RAILWAY FURY"
    if subtitle_label != null:
        subtitle_label.text = "FOUR CROWNS. ONE LAST CHOICE."
    game_cards_grid.columns = 1
    _refresh_game_card_layout()

func _on_row_divers_button_pressed() -> void:
    preload("res://Games/RowDivers/RowDiversProgress.gd").free_aim_mode = true
    _start_game(Util.ACTIVE_GAME_ROW_DIVERS)
