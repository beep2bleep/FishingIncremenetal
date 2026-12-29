extends Node

func _ready() -> void:
    call_deferred("_verify")

func _verify() -> void:
    var demo := "--expected-demo" in OS.get_cmdline_user_args()
    var valid := bool(ProjectSettings.get_setting("global/Demo", false)) == demo
    valid = valid and int(ProjectSettings.get_setting("steam/initialization/app_id", 0)) == (4671300 if demo else 4671270)
    valid = valid and str(ProjectSettings.get_setting("application/config/name", "")) == "Data Breach Inc.: Hacking Incremental"
    valid = valid and str(ProjectSettings.get_setting("gameanalytics/build", "")) == "v1.3.2-controller.16"
    valid = valid and not OS.has_feature("editor")
    var menu_font: Font = load("res://Theme/Montserrat-SemiBold.ttf")
    var chinese: Font = load("res://Theme/Fallbacks/NotoSansCJKsc-Regular.otf")
    valid = valid and menu_font.fallbacks.has(chinese) and chinese.has_char(0x6e38)
    for path in ["res://Games/OpenPitEmpire/DataBreachTelemetry.gd", "res://Games/OpenPitEmpire/Scenes/OpenPitEmpireMain.gd", "res://Games/OpenPitEmpire/Scenes/OpenPitEmpireShipRenderer.gd", "res://UpgradeScreen.gd"]:
        valid = valid and load(path) != null
    print("DATA_BREACH_RELEASE_PROBE_PASS" if valid else "DATA_BREACH_RELEASE_PROBE_FAIL")
    get_tree().quit(0 if valid else 1)
