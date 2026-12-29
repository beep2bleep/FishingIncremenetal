extends Node

var panel: Control
var design_size: Vector2

func attach(target: Control, preferred_size := Vector2.ZERO) -> void:
    design_size = preferred_size
    target.add_child(self)

func _ready() -> void:
    panel = get_parent() as Control
    panel.set_anchors_preset(Control.PRESET_TOP_LEFT)
    panel.minimum_size_changed.connect(_fit, CONNECT_DEFERRED)
    panel.visibility_changed.connect(_fit)
    get_viewport().size_changed.connect(_fit, CONNECT_DEFERRED)
    process_mode = PROCESS_MODE_ALWAYS
    process_priority = 100
    _fit()

func _fit() -> void:
    set_process(panel.is_visible_in_tree())
    if is_processing():
        panel.size = design_size.max(panel.get_combined_minimum_size())
        _center(Rect2(Vector2.ZERO, panel.size))

func _center(bounds: Rect2) -> void:
    if not bounds.has_area():
        return
    var viewport := panel.get_viewport_rect().size
    var ratio := viewport * 0.96 / bounds.size
    panel.scale = Vector2.ONE * minf(1.0, minf(ratio.x, ratio.y))
    panel.position = viewport * 0.5 - bounds.get_center() * panel.scale

# Late layout, translations or dynamic wave choices can extend past the panel.
# Check actual transformed button bounds while the summary is on screen.
func _process(_delta: float) -> void:
    var viewport := panel.get_viewport_rect()
    var bounds := panel.get_global_rect()
    for button in panel.find_children("*", "BaseButton", true, false):
        if button.is_visible_in_tree():
            bounds = bounds.merge(button.get_global_rect())
    if not viewport.encloses(bounds):
        _center(panel.get_global_transform().affine_inverse() * bounds)
