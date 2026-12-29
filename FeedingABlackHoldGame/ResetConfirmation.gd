extends CanvasLayer

# A Window renders above the software cursor and takes its controller events.
# Keep the confirmation in the same viewport as VirtualCursor instead.
signal confirmed

var heading := Label.new()
var body := Label.new()
var yes := Button.new()
var no := Button.new()
var title: String:
    set(value): heading.text = value
var dialog_text: String:
    set(value): body.text = value

func _init() -> void:
    layer = 150
    hide()

func _ready() -> void:
    var shade := ColorRect.new()
    shade.color = Color(0, 0, 0, 0.72)
    add_child(shade)
    shade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    var panel := PanelContainer.new()
    shade.add_child(panel)
    var margin := MarginContainer.new()
    for side in ["left", "right", "top", "bottom"]:
        margin.add_theme_constant_override("margin_" + side, 32)
    panel.add_child(margin)
    var column := VBoxContainer.new()
    column.custom_minimum_size.x = 720
    column.add_theme_constant_override("separation", 24)
    margin.add_child(column)
    for label in [heading, body]:
        label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
        label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
        label.add_theme_font_size_override("font_size", 34 if label == heading else 26)
        column.add_child(label)
    var row := HBoxContainer.new()
    row.add_theme_constant_override("separation", 20)
    column.add_child(row)
    for button in [no, yes]:
        button.custom_minimum_size.y = 72
        button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
        button.focus_mode = Control.FOCUS_NONE
        button.add_theme_font_size_override("font_size", 28)
        row.add_child(button)
    no.pressed.connect(hide)
    yes.pressed.connect(_confirm)
    preload("res://RunPanelFit.gd").new().attach(panel)

func get_ok_button() -> Button:
    return yes

func get_cancel_button() -> Button:
    return no

func popup_centered(_size := Vector2i.ZERO) -> void:
    show()
    await get_tree().process_frame
    if visible:
        VirtualCursor.move_to_control(no)

func _confirm() -> void:
    hide()
    confirmed.emit()

func _input(event: InputEvent) -> void:
    if not visible:
        return
    if event.is_action_pressed("ui_cancel") or event.is_action_pressed("back") or (event is InputEventJoypadButton and event.pressed and event.button_index == JOY_BUTTON_B):
        hide()
        get_viewport().set_input_as_handled()
    elif event.is_action_pressed("ui_left") or event.is_action_pressed("ui_right"):
        VirtualCursor.move_to_control(no if event.is_action_pressed("ui_left") else yes)
        get_viewport().set_input_as_handled()
    elif event is InputEventKey and event.is_action_pressed("ui_accept"):
        get_viewport().set_input_as_handled()
        if VirtualCursor.is_over_control(yes):
            _confirm()
        else:
            hide()
