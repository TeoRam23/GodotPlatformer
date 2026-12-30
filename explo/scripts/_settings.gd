extends Node

#jeg tror jeg lagrer til settings så jeg kanskje kan ha flere filer for savefiles men ha samme settings, for nå
var save_path = "user://settings.save"

# Audio behandles av settings her
var general_bus = AudioServer.get_bus_index("Master")
var music_bus = AudioServer.get_bus_index("Music")
var sfx_bus = AudioServer.get_bus_index("SFX")
var death_bus = AudioServer.get_bus_index("Death")
var pellet_bus = AudioServer.get_bus_index("Pellet")


# HUSK å legge nye settinger til i SAVE og LOAD func-ene!
var show_game_timer = true
var show_level_timer = true
var show_death_counter = true

var locked_cursor = true

var touch_mode = false

var no_walking = false
var constant_throwing = false
var zero_gravity = false

var remember_cursor_position = false


var general_audio := 1.0
var music_audio := 1.0
var sfx_audio := 1.0
var death_audio := 1.0
var pellet_audio := 1.0

var screen_size = 0
var true_colors = true
var touch_transparency := 0.5
var speedrun_mode := true
var start_delay := false
var launch_buffer := true


# Called when the node enters the scene tree for the first time.
func _ready():
	# dette burde ikke være her når vi er ferdig! AAAAAAAAAAAA
	#save_settings()
	
	load_settings()
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	pass

func save_settings():
	# dette er hvordan jeg lagrer til settings
	var file = FileAccess.open(save_path, FileAccess.WRITE)
	
	file.store_var(show_game_timer)
	file.store_var(show_level_timer)
	file.store_var(show_death_counter)
	
	file.store_var(locked_cursor)
	
	file.store_var(touch_mode)
	
	file.store_var(no_walking)
	file.store_var(constant_throwing)
	file.store_var(zero_gravity)
	
	file.store_var(remember_cursor_position)
	
	file.store_var(general_audio)
	file.store_var(music_audio)
	file.store_var(sfx_audio)
	file.store_var(death_audio)
	file.store_var(pellet_audio)
	
	file.store_var(screen_size)
	file.store_var(true_colors)
	file.store_var(touch_transparency)
	file.store_var(speedrun_mode)
	file.store_var(start_delay)
	file.store_var(launch_buffer)
		
	print("###########HOOOOOOOOOOOOOOOO saved this setting i think! #####################")
	
	update_audio()
	update_screen_size()
	
func load_settings():
	if FileAccess.file_exists(save_path):
		var file = FileAccess.open(save_path, FileAccess.READ)
		
		show_game_timer = file.get_var()
		show_level_timer = file.get_var()
		show_death_counter = file.get_var()
		
		locked_cursor = file.get_var()
		
		touch_mode = file.get_var()
		
		no_walking = file.get_var()
		constant_throwing = file.get_var()
		zero_gravity = file.get_var()
		
		remember_cursor_position = file.get_var()
		
		general_audio = file.get_var()
		music_audio = file.get_var()
		sfx_audio = file.get_var()
		death_audio = file.get_var()
		pellet_audio = file.get_var()
		
		screen_size = file.get_var()
		true_colors = file.get_var()
		touch_transparency = file.get_var()
		speedrun_mode = file.get_var()
		start_delay = file.get_var()
		launch_buffer = file.get_var()
		
		file.close()
	else:
		print("no savefile for settings, whoops :o")
	
	update_audio()
	update_screen_size()
	
	#if FileAccess.file_exists(save_path):
		#var file = FileAccess.open(save_path, FileAccess.READ)
		#all_time = file.get_var()
		#deaths = file.get_var()
		#johnnies = file.get_var()
		#johnny_mode = file.get_var()
		#levels_completed = file.get_var()
		##print(levels_completed)
		#file.close()
	#else:
		#print('Welp, no save here ¯\\_ツ)_/¯')
		#return

func update_audio():
	AudioServer.set_bus_volume_linear(general_bus, Settings.general_audio)
	AudioServer.set_bus_volume_linear(music_bus, Settings.music_audio)
	AudioServer.set_bus_volume_linear(sfx_bus, Settings.sfx_audio)
	AudioServer.set_bus_volume_linear(death_bus, Settings.death_audio)
	AudioServer.set_bus_volume_linear(pellet_bus, Settings.pellet_audio)
	

func update_screen_size():
	#screen_size = Vector2i(640, 360)
	#screen_size = Vector2i(640*3, 360*3)
	if screen_size == 0:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
		print("huh")
	elif screen_size == 1:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
		DisplayServer.window_set_size(Vector2i(1920, 1080))
	elif screen_size == 2:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
		DisplayServer.window_set_size(Vector2i(1280, 720))
	elif screen_size == 3:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
		DisplayServer.window_set_size(Vector2i(640, 360))
