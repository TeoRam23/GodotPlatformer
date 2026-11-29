extends Label


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("left") or event.is_action_pressed("right"):
		var tween = get_tree().create_tween()
		tween.tween_property(self, "modulate:a", 1, 0.5)
