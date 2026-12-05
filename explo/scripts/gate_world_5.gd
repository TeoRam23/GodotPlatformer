extends StaticBody2D

@onready var lock_container: GridContainer = $LockContainer
@onready var collision_gate: CollisionShape2D = $CollisionGate
@onready var collision_area: CollisionShape2D = $PlayerArea/CollisionArea
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var poof_particle: CPUParticles2D = $PoofParticle

@export var always_closed = false
@export var force_full = false

@onready var audio_tick: AudioStreamPlayer2D = $AudioTick
var gate_ticks_bus = AudioServer.get_bus_index("GateTicks")
@onready var audio_ticks_all: AudioStreamPlayer2D = $AudioTicksAll
@onready var audio_gate_open: AudioStreamPlayer2D = $AudioGateOpen

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if always_closed:
		VariableManager.opened_w5_gate = false
		VariableManager.save_variables()
		
	if VariableManager.opened_w5_gate:
		collision_gate.disabled = true
		collision_area.disabled = true
		sprite_2d.visible = false
		lock_container.visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_player_area_body_entered(body: Node2D) -> void:
	collision_area.set_deferred("disabled", true)
	animate_opening()


func animate_opening():
	var keys_collected = VariableManager.level_keys.size()
	
	if force_full:
		keys_collected = 16
	var will_open = true
	
	await get_tree().create_timer(0.150, false).timeout
	if keys_collected > 0:
		audio_ticks_all.play()
	for child in lock_container.get_children():
		if keys_collected > 0:
			child.visible = true
			#child.modulate = Color(18.892, 18.892, 18.892)
			
			#var pitch_effect = AudioServer.get_bus_effect(gate_ticks_bus, 0)
			#pitch_effect.pitch_scale = 0.3 + (0.7 / keys_collected)
			##audio_tick.pitch_scale = 0.3 + (0.7 / keys_collected)
			#audio_tick.play()
			
			keys_collected -= 1
			
			
			await get_tree().create_timer(0.166, false).timeout
		else:
			audio_ticks_all.stop()
			will_open = false
		print("still doing this")
	
	if will_open:
		await get_tree().create_timer(0.834, false).timeout
		collision_gate.disabled = true
		collision_area.disabled = true
		sprite_2d.visible = false
		lock_container.visible = false
		poof_particle.emitting = true
		audio_gate_open.play()
		
		VariableManager.opened_w5_gate = true
		
		VariableManager.save_variables()
	
	
