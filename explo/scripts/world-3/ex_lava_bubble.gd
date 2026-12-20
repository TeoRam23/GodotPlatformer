extends CharacterBody2D

@export var speed = 180.0
@export var jump_velocity = 0
@export var gravity_scale = 0.69
@export var max_down_velocity = 300
@export var show_particles = true
@export var float_on_spawn = true
@export var starts_in_lava := false

var lava_can_kill = false

var start_pos = Vector2(0, 0)

var last_floor_check = false
var last_vel_check = Vector2.ZERO

@onready var visible_on_screen_notifier_2d = $VisibleOnScreenNotifier2D
@onready var ooze_particle = $OozeParticle

@onready var body_sprite: Node2D = $W5SpriteSwapper
@onready var face_sprite: Sprite2D = $W5SpriteSwapper/BodySprite/FaceSprite
@onready var float_timer = $FloatTimer
@onready var collision_shape_2d = $CollisionShape2D

@onready var audio_appear: AudioStreamPlayer2D = $AudioHolder/AudioAppear
@onready var audio_leave: AudioStreamPlayer2D = $AudioHolder/AudioLeave

var timer_started = false
# -142.0 for 1 block
# -323.5 for 5 block
# -601.0 for 17 block
# -460.0 for 10 block
# y = −0.03486x − 3.9499
# y = block
# x = velocetey

# x = (𝑦+3,9499)/(−0,03486)


# m=-3.485838779956427
# b=3.94989106753812634

# x=(𝑦+3.94989106753812634)/(-0.03485838779956427)

#y−y1 = m(x − x1)
# lineært virket ikke... ÆÆÆÆÆ

var activated = false
# Get the gravity from the project settings to be synced with RigidBody nodes.
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
#ÆÆÆÆÆÆÆÆÆÆÆÆÆÆÆÆÆÆÆÆÆÆÆÆÆÆÆÆÆ har ikke testet velocity.x og om det er likkens ÆÆÆÆÆÆÆÆÆÆÆÆÆÆÆÆÆÆÆÆÆ
#ok

func _ready():
	#print("I AM A NEW BUBBLE")
	#print(lava_can_kill)
	var stage = get_tree().current_scene.name
	var world_number = int(stage.split()[0])
	if world_number == 5:
		ooze_particle = $MoozheParticle
	
	start_pos = position
	
	
	
	
	# kalkulerer velocetey for hvor høyt den skal hoppe
	#jump_velocity = (-0.000463931+sqrt(-0.000463931**2 - (0.000185132*(0.0007942-(blocks_tall+(extra_pxl*0.0625))))))/(0.000046283*2) *-1


func _physics_process(delta):
	#if visible_on_screen_notifier_2d.is_on_screen():
		#print("My velocity.y: ", velocity.y)
	if !activated:
		velocity = Vector2.ZERO
		#visible = false
	#else:
		#visible = true
	

	
	var collision = move_and_slide()
	
	if collision:
		if is_on_wall():
			velocity.x = abs(speed) * get_wall_normal().x
		if is_on_ceiling():
			#print("woop cell ", velocity.y)
			velocity.y = abs(last_vel_check.y)
			

	update_face()
	# Add the gravity.
	if not is_on_floor() and activated:
		if velocity.y < max_down_velocity:
			velocity.y += gravity * delta * gravity_scale
		if velocity.y > max_down_velocity:
			velocity.y -= max_down_velocity * 0.035
			if velocity.y < max_down_velocity:
				velocity.y = max_down_velocity
	
	if (!is_on_floor() and last_floor_check) or (last_vel_check.y < 0 and velocity.y == 0):
		#print("HEY---")
		#print(last_vel_check.y)
		#if last_vel_check.y < 0:
			#print("weird...")
		#print("starting timer")
		float_timer.start()
		timer_started = true
		#print("skjekker bare alle muligheter")
	
	if float_timer.time_left > 0 and velocity.y > 0 and timer_started:
		#print(float_timer.time_left)
		#print("yup")
		velocity.y = 0
	
	last_floor_check = is_on_floor()
	last_vel_check = velocity
	
	

	# Handle jump.
	if Input.is_action_just_pressed("back") and 1==2:
		
		velocity.y = jump_velocity
		#y=0.000046283x^{2}+-0.000463931\left(x\right)+0.0007942
		#velocity.y =  #/ 17 * blocks_tall
		
		#velocity.y = (-0.000463931+sqrt(-0.000463931**2 - (0.000185132*(0.0007942-(blocks_tall+(extra_pxl*0.0625))))))/(0.000046283*2) *-1
		#print(velocity.y)
		#velocity.y = 601

		
		activated = true

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	#var direction = Input.get_axis("ui_left", "ui_right")
	#if direction:
		#velocity.x = direction * SPEED
	#else:
		#velocity.x = move_toward(velocity.x, 0, SPEED)


#func _process(delta):
	#if timer.time_left < 1.184 and timer.time_left > 1.1:
		#print("TOPPERS")


func reset_bubble():
	audio_leave.global_position = global_position
	SfxDeconflicter.play(audio_leave)
	#print("Killed... right?")
	position = start_pos
	# stop partikler
	activated = false
	lava_can_kill = false
	ooze_particle.emitting = false
	velocity = Vector2.ZERO
	body_sprite.visible = false
	#collision_shape_2d.disabled = true



func launch_bubble():
	audio_appear.global_position = global_position
	SfxDeconflicter.play(audio_appear)
	#print("Let's-a go! ", randi_range(1, 20))
	velocity.y = jump_velocity
	velocity.x = speed
	activated = true
	ooze_particle.emitting = true
	body_sprite.visible = true
	#collision_shape_2d.disabled = false
	if !show_particles:
		ooze_particle.visible = false
	
	#print("ma jump: ",jump_velocity)
	if jump_velocity == 0 and float_on_spawn == true:
		float_timer.start()
		timer_started = true
	
	if not starts_in_lava:
		lava_can_kill = true
	

	


func _on_lava_detector_body_entered(body):
	#print("I do see you ", lava_can_kill)
	if lava_can_kill:
		reset_bubble()


func _on_lava_detector_body_exited(body):
	#print("left the lava")
	if activated:
		#print("I live! ", self)
		lava_can_kill = true


func update_face():
	if velocity.x > 0:
		face_sprite.position.x = 2
	elif velocity.x < 0:
		face_sprite.position.x = -2
	else:
		face_sprite.position.x = 0
	if velocity.y > 0:
		face_sprite.position.y = 2
	elif velocity.y < 0:
		face_sprite.position.y = -2
	else:
		face_sprite.position.y = 0


func _on_float_timer_timeout():
	pass
	# den var 0.043!!!!
