extends Area2D

@onready var bushy_npc_collision: CollisionShape2D = $BushyNpcCollision
@onready var sign_sprite: Node2D = $SignSprite
@onready var sign_sprite_full: Sprite2D = $SignSprite/SignSpriteFull
@onready var bushy_get_animation: AnimatedSprite2D = $BushyGetAnimation

@onready var bushy_npc_area_2: Area2D = $BushyNpcArea2
@onready var bushy_npc_collision_2: CollisionShape2D = $BushyNpcArea2/BushyNpcCollision2
@onready var bushy_play_sprite: Sprite2D = $BushyPlaySprite
@onready var jeffrey_play_sprite: Sprite2D = $JeffreyPlaySprite

@onready var jeffrey_particle: CPUParticles2D = $JeffreyParticle
@onready var bushy_particle: CPUParticles2D = $BushyParticle

@onready var bushy_get_dialogue: CanvasLayer = $BushyGetDialogue
@onready var bushy_get_johnny_dialogue: CanvasLayer = $BushyGetJohnnyDialogue
@onready var bushy_play_dialogue: CanvasLayer = $BushyPlayDialogue
@onready var jeffrey_play_dialogue: CanvasLayer = $JeffreyPlayDialogue

@onready var spacebar_indicator: Node2D = $SpacebarIndicator
@onready var spacebar_indicator2: Node2D = $BushyNpcArea2/SpacebarIndicator

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	VariableManager.bushy_activated = false
	
	if VariableManager.johnnies < 40 and 1==2:
		visible = false
		bushy_npc_collision.disabled = true
		bushy_npc_collision_2.disabled = true
	
	elif VariableManager.bushy_activated:
		set_up_bushy_npc()
		


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("start"):
		if get_overlapping_bodies() and not VariableManager.bushy_activated:
			if VariableManager.character_id == 1:
				#print(bushy_npc_collision.disabled)
				bushy_npc_collision.disabled = true
				bushy_get_johnny_dialogue.call_deferred("start")
				#bushy_get_johnny_dialogue.start()
				await Events.pls_dialogue_finished
				print("the dialogue has FINISHED")
				bushy_npc_collision.disabled = false
			else:
				activate_bushy()
		elif bushy_npc_area_2.get_overlapping_bodies() and VariableManager.bushy_activated:
			play_bushy()

func activate_bushy():
	spacebar_indicator.hide_icon()
	
	get_tree().paused = true
	VariableManager.pausing_disabled = true
	
	var tween = get_tree().create_tween()
	tween.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
	tween.tween_property(sign_sprite, "position:y", 24.0, 0.5).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN)
	await get_tree().create_timer(0.3, true).timeout
	sign_sprite_full.visible = false
	await tween.finished
	
	
	bushy_get_animation.visible = true
	bushy_get_animation.play("default")
	



func _on_bushy_get_animation_finished() -> void:
	VariableManager.bushy_activated = true
	VariableManager.save_variables()
	set_up_bushy_npc()
	
	get_tree().paused = false
	
	bushy_get_dialogue.start()
	
	var do_swap = await Events.pls_dialogue_finished
	if do_swap:
		swap_bushy()


func set_up_bushy_npc():
	sign_sprite.visible = false
	bushy_get_animation.visible = false
	bushy_play_sprite.visible = true


func play_bushy():
	if VariableManager.character_id != 2:
		bushy_play_dialogue.start()
	else:
		jeffrey_play_dialogue.start()
	
	var do_swap = await Events.pls_dialogue_finished
	if do_swap:
		swap_bushy()


func _on_body_entered(body: Node2D) -> void:
	if not VariableManager.bushy_activated:
		spacebar_indicator.show_icon()

func _on_body_exited(body: Node2D) -> void:
	if not VariableManager.bushy_activated:
		spacebar_indicator.hide_icon()

func _on_bushy_npc_area_2_body_entered(body: Node2D) -> void:
	if VariableManager.bushy_activated:
		spacebar_indicator2.show_icon()

func _on_bushy_npc_area_2_body_exited(body: Node2D) -> void:
	if VariableManager.bushy_activated:
		spacebar_indicator2.hide_icon()



func swap_bushy():
	if VariableManager.character_id != 2:
		Events.swap_character(2)
		bushy_play_sprite.visible = false
		jeffrey_play_sprite.visible = true
		#johnny_play_sprite.use_parent_material = true
		#jeffrey_particle.emitting = true
	elif VariableManager.character_id == 2:
		Events.swap_character(0)
		bushy_play_sprite.visible = true
		jeffrey_play_sprite.visible = false
		#johnny_play_sprite.use_parent_material = false
		#johnny_particle.emitting = true
	
	VariableManager.save_variables()
