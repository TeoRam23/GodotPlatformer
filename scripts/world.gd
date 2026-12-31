extends Node2D

@export var title = "World"
@export var next_level: PackedScene
@export var unlock_level_path: String
@export var show_mouse = false
@export var hub = false
@export var bonus = false

@onready var poof_level_animation = $PoofLevelAnimation
@onready var pause_menu = $PauseMenu
@onready var level_overlay = $LevelOverlay

@onready var canvas_complete: CanvasLayer = $CanvasComplete
@onready var level_completed: ColorRect = $CanvasComplete/LevelCompleted
@onready var you_did_label: Label = $CanvasComplete/LevelCompleted/YouDidLabel
@onready var new_record_label: Label = $"CanvasComplete/LevelCompleted/New RecordLabel"
@onready var black_screen = $CanvasComplete/BlackScreen
@onready var time_labels: Control = $CanvasComplete/TimeLabels
@onready var best_time_label: Label = $CanvasComplete/TimeLabels/BestTimeLabel
@onready var best_time_number: Label = $CanvasComplete/TimeLabels/BestTimeNumber
@onready var your_time_label: Label = $CanvasComplete/TimeLabels/YourTimeLabel
@onready var your_time_number: Label = $CanvasComplete/TimeLabels/YourTimeNumber

@onready var back_front_1: Sprite2D = $ParallaxFront/BackFront1
@onready var back_middle_1: Sprite2D = $ParallaxMiddle/BackMiddle1
@onready var back_back_2: Sprite2D = $ParallaxBack/BackBack2
@onready var back_middle_2: Sprite2D = $ParallaxMiddle/BackMiddle2
@onready var back_front_2: Sprite2D = $ParallaxFront/BackFront2
@onready var back_middle_3: Sprite2D = $ParallaxMiddle/BackMiddle3
@onready var back_front_3: Sprite2D = $ParallaxFront/BackFront3
@onready var back_lava_3: Sprite2D = $ParallaxLava/BackLava3
@onready var parallax_lava: Parallax2D = $ParallaxLava
@onready var back_stars_4: Sprite2D = $ParallaxStars/BackStars4


var johnny_collected = false

var first_frame = true
var waiting = false

var locked_mouse_mode = Input.MOUSE_MODE_CONFINED_HIDDEN

func _ready():
	if show_mouse:
		locked_mouse_mode = Input.MOUSE_MODE_CONFINED
	if hub:
		if VariableManager.world_we_entered == "1":
			Events.tp_player(Vector2(0,11))
		elif VariableManager.world_we_entered == "2":
			Events.tp_player(Vector2(-144,-165))
		elif VariableManager.world_we_entered == "3":
			Events.tp_player(Vector2(144,-165))
		elif VariableManager.world_we_entered == "4":
			Events.tp_player(Vector2(0,-389))
		elif VariableManager.world_we_entered == "5":
			Events.tp_player(Vector2(0,619))
	#RenderingServer.set_default_clear_color(Color.BLACK)
	#RenderingServer.set_default_clear_color(Color(0.102, 0.102, 0.133))
	#RenderingServer.set_default_clear_color(Color(0.11, 0.11, 0.125))
	#RenderingServer.set_default_clear_color(Color.DARK_GREEN)
	Events.level_completed.connect(show_level_completed) #sjekker om noe har sendt "level_completed"
	
	Input.mouse_mode = locked_mouse_mode
	Input.warp_mouse(get_window().size * 0.5)
	VariableManager.pausing_disabled = false
	
	
	#level_overlay.update_title(title)
	Events.share_title(title)
	black_screen.reveal_level()
	
	Events.pls_johnny_collected.connect(lets_collect_johnny)
	
	# Select level button krever at navnet på filen gjelder som id, så da må vi gjøre det her og
	var path := scene_file_path
	var my_current_name := path.get_file().get_basename()
	# forteller manager at denne banen er tilgjengelig, men er ikke klart enda
	var this_level = {"id": my_current_name, "title": title, "completed": false, "best_time": -1.0, "johnny_collected": false}
	VariableManager.update_level_to(this_level)
	
	var level_world = int(name.split()[0])
	if level_world == 2:
		back_front_2.visible = true
		back_middle_2.visible = true
		back_back_2.visible = true
	elif level_world == 3:
		back_front_3.visible = true
		back_middle_3.visible = true
		back_lava_3.visible = true
	elif level_world == 4:
		back_stars_4.visible = true
	else:
		back_front_1.visible = true
		back_middle_1.visible = true

	# hvis vi er i vanlig bane spiller vi musikk bassert på verdenen
	# hvis ikke spiller vi spesifikk musikk for hubben
	if hub:
		MusicPlayer.play_hub_music()
	elif bonus:
		MusicPlayer.play_bonus_music()
	else:
		MusicPlayer.play_world_music(name)
	

	
	
#func _process(delta):
	#if first_frame:
		#reveal_level()
		#print("donet")
		#first_frame = false
	#if Input.is_action_pressed("musL"):
		#if Input.mouse_mode == Input.MOUSE_MODE_VISIBLE:
			#Input.mouse_mode = Input.MOUSE_MODE_CONFINED_HIDDEN
	
func show_level_completed():
	var path := scene_file_path
	var my_current_name := path.get_file().get_basename()
	
	var old_level = VariableManager.find_level(my_current_name).duplicate()
	var level_time = level_overlay.time_label.time_elapsed
	if Settings.no_walking or Settings.constant_throwing or Settings.zero_gravity or VariableManager.character_id == 2:
		level_time = 359999
	var this_level = {"id": my_current_name, "title": title, "completed": true, "best_time": level_time, "johnny_collected": johnny_collected}
	handle_complete_screen(this_level, old_level)
	#await black_screen.transition_level()
	#await LevelTransition.fade_to_black()
	
	# i variablemanager gjør dette ingenting, men jeg vil ikke fjerne det enda
	# JO i overlay brukes dette for å holde tittelen oppe hvis man dør før den forsvinner!
	VariableManager.current_title_time = 3
	if johnny_collected:
		VariableManager.up_the_johnnies()
	
	# id-en blir &"ekte_id" og det er helt greit at & er der, det går bra
	VariableManager.update_level_to(this_level)
	
	
	# dette er for å åpne opp en annen bane
	if unlock_level_path:
		
		var load_level = load(unlock_level_path)
		if load_level != null:
			# Vi finner id fra selve fila siden det er den vi refererrer når vi lagrer og finner leveler
			var level_part = unlock_level_path.get_file()
			level_part = level_part.substr(0, level_part.rfind("."))
			
			var instanced_level = load_level.instantiate()
			var unlock_level = {"id": level_part, "title": instanced_level.title, "completed": false, "best_time": -1.0, "johnny_collected": false}
			VariableManager.update_level_to(unlock_level)
			instanced_level.free()
		load_level = null
		
	VariableManager.save_variables()
	
	
	# vi lagrer all informasjonen med én gang du klarer banen, men før du venter til neste bane
	await get_tree().create_timer(1).timeout
	await poof_level_animation.hide_level()
	
	# hvis next_level ikke er satt, drar vi tilbake til hub, så kan man fortsette å spille
	if not next_level is PackedScene:
		# bruker change_scene_to_file siden jeg allerede gjør dette i pause menu. Finnes kanskje en bedre måte å gjøre dette
		get_tree().change_scene_to_file("res://levels/hub.tscn")
	elif Settings.speedrun_mode and old_level.completed == true:
		get_tree().reload_current_scene()
	else:
		get_tree().change_scene_to_packed(next_level)
	#LevelTransition.fade_from_black()

func un_pause():
	#print("ugh")
	Input.mouse_mode = locked_mouse_mode
	pause_menu.visible = false
	level_overlay.show_rest(false)
	VariableManager.set_deferred("pausing_disabled", false)
	if not Settings.touch_mode:
		Input.warp_mouse(get_window().size * 0.5)

func _input(event):
	if event.is_action_pressed("cancel") and not waiting and not VariableManager.pausing_disabled:
		
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		if not Settings.touch_mode:
			Input.warp_mouse(get_window().size * 0.5)
		
		pause_menu.visible = true
		pause_menu.i_am_paused = true
		level_overlay.show_rest(true)
		
		VariableManager.pausing_disabled = true
		#print("denne kjører jo")
		get_tree().paused = true
	
	
	# Brukes for å endre til window eller fullscreen
	if Input.is_action_just_pressed("RMB") and 1==2:
		if DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_WINDOWED:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
		else:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
		
	# Dette er en måte å få pila til å loope rundt skjermen. Jeg trenger det ikke mer, men det er her hvis jeg trenger det senere!
	if Input.mouse_mode != Input.MOUSE_MODE_VISIBLE and 1==2:
		if event is InputEventMouseMotion:
			var screen_pos = get_screen_transform().origin * -1
			var mouse_pos = get_global_mouse_position()
			var windows_size = get_window().size
			#print(screen_pos)
			#print(mouse_pos)
			#print(mouse_pos - screen_pos)
			#print(windows_size)
			
			# Det å skjekke over og under hjelper ikke med at musa noen ganger ikke blir brakt til andre siden
			var new_mouse_pos = Vector2((mouse_pos.x - screen_pos.x) * (windows_size.x/640.0), (mouse_pos.y - screen_pos.y) * (windows_size.y/360.0))
			var old_mouse_pos = new_mouse_pos
			#print(new_mouse_pos)
			
			if new_mouse_pos.x <= 0:
				new_mouse_pos.x = windows_size.x - 2
			elif new_mouse_pos.x >= windows_size.x - 1:
				new_mouse_pos.x = 2
			if new_mouse_pos.y <= 0:
				new_mouse_pos.y = windows_size.y - 2
			elif new_mouse_pos.y >= windows_size.y - 1:
				new_mouse_pos.y = 2
			
			#if mouse_pos.x <= screen_pos.x:
				#new_mouse_pos.x = windows_size.x - 2
			#elif mouse_pos.x >= screen_pos.x + windows_size.x * 0.5 - 0.5:
				#new_mouse_pos.x = 1
			#if mouse_pos.y <= screen_pos.y:
				#new_mouse_pos.y = windows_size.y - 2
			#elif mouse_pos.y >= screen_pos.y + windows_size.y * 0.5 - 0.5:
				#new_mouse_pos.y = 1
			
			# Dette brukes ikke mer!
			VariableManager.mouse_warped = Vector2(0, 0)
			if new_mouse_pos != old_mouse_pos and 2 == 1:
				Input.warp_mouse(new_mouse_pos)
				
				if new_mouse_pos.x != old_mouse_pos.x:
					VariableManager.mouse_warped.x = new_mouse_pos.x
				if new_mouse_pos.y != old_mouse_pos.y:
					VariableManager.mouse_warped.y = new_mouse_pos.y
				
				print("warped mate")
		

func lets_collect_johnny():
	johnny_collected = true

func handle_complete_screen(new_level: Dictionary, old_level: Dictionary):
	if old_level.completed == false \
	or Settings.no_walking or Settings.constant_throwing or Settings.zero_gravity or VariableManager.character_id == 2:
		time_labels.visible = false
		canvas_complete.visible = true
	else:
		var did_we_beat = ""
		if new_level.best_time < old_level.best_time:
			# vis new record info
			you_did_label.visible = false
			new_record_label.visible = true
			best_time_label.text = "New best time:"
			best_time_number.text = format_time(new_level.best_time)
			your_time_label.visible = false
			your_time_number.visible = false
			
			did_we_beat = VariableManager.compare_time_to_gd(new_level.best_time, new_level.id)
		else:
			# vis begge tidene
			best_time_number.text = format_time(old_level.best_time)
			your_time_number.text = format_time(new_level.best_time)
			
			did_we_beat = VariableManager.compare_time_to_gd(old_level.best_time, new_level.id)
		
		# Viser gul eller blå tekst hvis vi slår eller har slått gold eller diamond time
		if did_we_beat == "diamond":
			best_time_label.add_theme_color_override("font_color", Color(0.173, 0.4, 0.784))
			best_time_number.add_theme_color_override("font_color", Color(0.173, 0.4, 0.784))
		elif did_we_beat == "gold":
			best_time_label.add_theme_color_override("font_color", Color(0.824, 0.722, 0.302))
			best_time_number.add_theme_color_override("font_color", Color(0.824, 0.722, 0.302))
		
		canvas_complete.visible = true
	

func format_time(time: float) -> String:
	var show_time = snappedf(time, 0.01666666666667)
	var minutes = int(floor(show_time * 0.01666666666667)) % 60
	var hours = int(floor(show_time / 3600))
	var seconds = int(show_time) % 60
	var millis = (show_time - floor(show_time)) * 1000
	var time_text = "%02d:%02d.%03d" % [minutes, seconds, millis]
	if hours:
		time_text = str(int(hours))+":" + time_text
	return time_text



func _notification(what):
	if what == NOTIFICATION_WM_CLOSE_REQUEST:
		Events.general_leaving()

#func reveal_level():
	#black_screen.visible = true
	#var tween = create_tween()
	#tween.tween_property(black_screen, "size", black_screen.size, 0.6) # litt delay
	#tween.tween_property(black_screen, "position", black_screen.position + Vector2(320, 0), 1).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	
	
	#print("...")
	#if black_screen.position.x < 1000:
		#black_screen.position.x += 1
		#call_deferred("reveal_level")
	
#func _process(delta: float) -> void:
	#
	#parallax_lava.scroll_offset.x += 1.0


func _on_timer_timeout() -> void:
	parallax_lava.scroll_offset.x -= 4.0
	pass # Replace with function body.
