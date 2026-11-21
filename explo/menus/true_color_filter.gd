extends CanvasLayer
@onready var color_rect: ColorRect = $ColorRect


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Events.pls_save_settings_yall.connect(set_filter)
	set_filter(true)
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func set_filter(save_not_get):
	print("color changing ", save_not_get)
	if Settings.true_colors:
		color_rect.visible = true
		color_rect.set_instance_shader_parameter("active", true)
	else:
		color_rect.visible = false
		color_rect.set_instance_shader_parameter("active", false)
