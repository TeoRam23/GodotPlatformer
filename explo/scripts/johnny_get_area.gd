extends Area2D

@onready var johnny_npc_collision: CollisionShape2D = $JohnnyNpcCollision

@onready var johnny_get_animation: AnimatedSprite2D = $JohnnyGetAnimation
@onready var johnny_get_sprite: Sprite2D = $JohnnyGetSprite
@onready var johnny_get_dialogue: CanvasLayer = $JohnnyGetDialogue
@onready var johnny_get_dialogue_full: CanvasLayer = $JohnnyGetDialogueFull

@onready var johnny_play_sprite: Sprite2D = $JohnnyPlaySprite
@onready var johnny_play_dialogue: CanvasLayer = $JohnnyPlayDialogue
@onready var jeffrey_play_dialogue: CanvasLayer = $JeffreyPlayDialogue

@onready var johnny_particle: CPUParticles2D = $JohnnyParticle
@onready var jeffrey_particle: CPUParticles2D = $JeffreyParticle

@onready var johnny_npc_area_2: Area2D = $JohnnyNpcArea2

@onready var spacebar_indicator: Node2D = $SpacebarIndicator
@onready var spacebar_indicator2: Node2D = $JohnnyNpcArea2/SpacebarIndicator2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#Events.pls_dialogue_finished.connect(swap_johnny)
	
	VariableManager.johnny_activated = false
	print("any johnny? ",VariableManager.johnny_activated)
	if VariableManager.johnny_activated == true:
		set_up_johnny_npc()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("start"):
		if get_overlapping_bodies() and not VariableManager.johnny_activated:
			activate_johnny()
		elif johnny_npc_area_2.get_overlapping_bodies() and VariableManager.johnny_activated:
			print("muahahahah!")
			play_johnny()

func activate_johnny():
	spacebar_indicator.hide_icon()
	
	get_tree().paused = true
	VariableManager.pausing_disabled = true
	
	var tween = get_tree().create_tween()
	tween.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
	tween.tween_property(johnny_get_sprite, "position:y", 72.0, 0.5).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN)
	await tween.finished
	
	johnny_get_animation.visible = true
	johnny_get_animation.play("default")

	

func _on_johnny_get_animation_animation_finished() -> void:
	VariableManager.johnny_activated = true
	#VariableManager.save_variables()
	set_up_johnny_npc()
	
	get_tree().paused = false
	#VariableManager.pausing_disabled = true
	
	if VariableManager.johnnies < 40:
		johnny_get_dialogue.start()
	else:
		johnny_get_dialogue_full.start()
	var do_swap = await Events.pls_dialogue_finished
	if do_swap:
		swap_johnny()
	

func play_johnny():
	if VariableManager.character_id != 1:
		johnny_play_dialogue.start()
	else:
		jeffrey_play_dialogue.start()
	
	var do_swap = await Events.pls_dialogue_finished
	if do_swap:
		swap_johnny()
	



func set_up_johnny_npc():
	johnny_get_animation.visible = false
	johnny_get_sprite.visible = false
	johnny_play_sprite.visible = true
	#johnny_npc_collision.position.x = 16.0 # plassen der den går over play johnny


func swap_johnny():
	if VariableManager.character_id != 1:
		Events.swap_character(1)
		johnny_play_sprite.use_parent_material = true
		jeffrey_particle.emitting = true
	elif VariableManager.character_id == 1:
		Events.swap_character(0)
		johnny_play_sprite.use_parent_material = false
		johnny_particle.emitting = true
	
	print("Wait we johns? ", VariableManager.johnny_activated)
	
	VariableManager.save_variables()


func _on_body_entered(body: Node2D) -> void:
	if not VariableManager.johnny_activated:
		spacebar_indicator.show_icon()


func _on_body_exited(body: Node2D) -> void:
	if not VariableManager.johnny_activated:
		spacebar_indicator.hide_icon()


func _on_body_entered_2(body: Node2D) -> void:
	if VariableManager.johnny_activated:
		spacebar_indicator2.show_icon()

func _on_body_exited_2(body: Node2D) -> void:
	if VariableManager.johnny_activated:
		spacebar_indicator2.hide_icon()
