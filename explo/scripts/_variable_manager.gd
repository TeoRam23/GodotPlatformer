extends Node

# får feilmelding ved bruk av variable.save, vet ikke hvorfor
#var save_path = "user://variable.save"
var save_path = "user://variable_1.save"
var save_path_2 = "user://variable_2.save"
var save_path_3 = "user://variable_3.save"
var save_path_default = "user://variable_default.save"

var save_file_used := 3

static var all_time = 0.0
static var deaths = 0
static var johnnies = 0
# jeg bruker ikke denne, men jeg er redd for å fjerne den fra save :(
static var keys_collected = 0
# array med id-en til alle banene hvor key er blitt collected
var level_keys = []

#static var johnny_mode = false
static var character_id = 0
# 0 er jeffrey, 1 er johnny, 2 er busk

static var johnny_activated = false

static var current_title_time = 3 ## lagres ikke i savefile! Men det går bra

#static var mouse_warped = Vector2.ZERO

# array med alle banene som er tilgjengelig og deres tid. -1 tid viser at banen ikke er klart enda
#var levels_completed = [{"id": &"1-1", "completed": false, "best_time": -1.0}]
static  var levels_completed = []

static var pausing_disabled = false

static var world_we_entered = "1" ## lagres ikke i savefile! Men det håndteres i start screen

static var saved_cursor_position = Vector2(75, 0) ## lagres ikke i savefile! Men det går bra

static var opened_johnny_gate = false
static var opened_w5_gate = false
static var opened_speed_gate = false

static var end_time = 0.0
static var end_deaths = 0
static var all_levels_time = 0.0
static var all_levels_deaths = 0

static var bushy_activated = false


static var gold_times := {
	"1-1": 3.0, 
	"1-2": 2.5,
	"1-3": 3.0,
	"1-4": 3.0,
	"1-5": 2.0,
	"1-6": 8.0,
	"1-7": 7.5,
	"1-8": 10.0,
	"1-9": 8.0,
	"1-10": 2.5,
	"1-11": 2.0,
	"1-12": 3.5,
	"1-13": 4.5,
	"1-14": 5.5,
	"1-15": 8.0,
	"1-16": 4.5,
	"1-17": 11.0,
	"1-18": 4.0,
	"1-19": 8.0,
	"1-20": 6.5,
	"1-21": 12.0,
	"1-22": 9.0,
	"1-23": 30.0,
	"1-24": 15.0,
	"1-25": 32.0,
	"1-A": 12.0,
	"1-B": 14.0,
	"1-C": 14.0,
	"1-D": 26.0,
	"2-1": 5.0,
	"2-2": 7.0,
	"2-3": 3.0,
	"2-4": 6.0,
	"2-5": 5.0,
	"2-6": 7.0,
	"2-7": 14.0,
	"2-8": 6.0,
	"2-9": 7.0,
	"2-10": 5.0,
	"2-11": 9.0,
	"2-12": 6.0,
	"2-13": 14.0,
	"2-14": 6.0,
	"2-15": 13.0,
	"2-16": 6.0,
	"2-17": 5.0,
	"2-18": 8.0,
	"2-19": 11.0,
	"2-20": 3.0,
	"2-21": 12.0,
	"2-22": 13.0,
	"2-23": 15.0,
	"2-24": 8.0,
	"2-25": 35.0,
	"2-A": 18.0,
	"2-B": 17.0,
	"2-C": 17.0,
	"2-D": 30.0,
	"3-1": 6.0,
	"3-2": 3.0,
	"3-3": 5.0,
	"3-4": 4.0,
	"3-5": 5.0,
	"3-6": 7.0,
	"3-7": 3.0,
	"3-8": 6.0,
	"3-9": 10.0,
	"3-10": 32.0,
	"3-11": 10.0,
	"3-12": 5.0,
	"3-13": 6.0,
	"3-14": 7.0,
	"3-15": 9.0,
	"3-16": 10.0,
	"3-17": 8.0,
	"3-18": 6.0,
	"3-19": 20.0,
	"3-20": 8.0,
	"3-21": 15.0,
	"3-22": 18.0,
	"3-23": 15.0,
	"3-24": 12.0,
	"3-25": 29.0,
	"3-A": 14.0,
	"3-B": 24.0,
	"3-C": 25.0,
	"3-D": 22.0,
	"4-1": 3.0,
	"4-2": 8.0,
	"4-3": 18.0,
	"4-4": 11.0,
	"4-5": 9.0,
	"4-6": 14.0,
	"4-7": 9.0,
	"4-8": 6.0,
	"4-9": 5.0,
	"4-10": 5.0,
	"4-11": 14.0,
	"4-12": 8.0,
	"4-13": 25.0,
	"4-14": 12.0,
	"4-15": 25.0,
	"4-16": 11.0,
	"4-17": 25.0,
	"4-18": 13.0,
	"4-19": 7.0,
	"4-20": 8.0,
	"4-21": 13.0,
	"4-22": 15.0,
	"4-23": 20.0,
	"4-24": 16.0,
	"4-25": 18.0,
	"4-A": 25.0,
	"4-B": 12.0,
	"4-C": 20.0,
	"4-D": 22.0,
	"5-1": 8.0,
	"5-2": 11.0,
	"5-3": 5.0,
	"5-4": 9.0,
	"5-5": 14.0,
	"5-6": 23.0,
	"5-7": 15.0,
	"5-8": 10.0,
	"5-9": 18.0,
	"5-10": 11.0,
	"5-11": 12.0,
	"5-12": 7.0,
	"5-13": 18.0,
	"5-14": 13.0,
	"5-15": 16.0,
	"5-16": 11.0,
	"5-17": 9.0,
	"5-18": 13.0,
	"5-19": 10.0,
	"5-20": 12.0,
	"5-21": 22.0,
	"5-22": 13.0,
	"5-23": 6.0,
	"5-24": 7.0,
	"5-25": 50.0
}
static var diamond_times := {
	"1-1": 1.450, 
	"1-2": 0.950,
	"1-3": 1.900,
	"1-4": 0.833,
	"1-5": 0.800,
	"1-6": 4.583,
	"1-7": 5.683,
	"1-8": 7.933,
	"1-9": 4.433,
	"1-10": 1.150,
	"1-11": 1.050,
	"1-12": 2.266,
	"1-13": 1.633,
	"1-14": 3.016,
	"1-15": 3.700,
	"1-16": 2.916,
	"1-17": 6.850,
	"1-18": 2.433,
	"1-19": 2.250,
	"1-20": 3.416,
	"1-21": 4.533,
	"1-22": 2.833,
	"1-23": 24.166,
	"1-24": 7.283,
	"1-25": 17.350,
	"1-A": 9.916,
	"1-B": 10.5,
	"1-C": 11.983,
	"1-D": 24.250,
	"2-1": 4.166,
	"2-2": 5.433,
	"2-3": 2.900,
	"2-4": 5.800,
	"2-5": 3.833,
	"2-6": 6.166,
	"2-7": 12.583,
	"2-8": 4.150,
	"2-9": 5.433,
	"2-10": 4.166,
	"2-11": 8.266,
	"2-12": 5.050,
	"2-13": 13.633,
	"2-14": 5.016,
	"2-15": 10.700,
	"2-16": 5.250,
	"2-17": 4.000,
	"2-18": 7.433,
	"2-19": 9.916,
	"2-20": 2.416,
	"2-21": 10.350,
	"2-22": 11.433,
	"2-23": 12.166,
	"2-24": 7.283,
	"2-25": 29.916,
	"2-A": 16.400,
	"2-B": 14.516,
	"2-C": 13.483,
	"2-D": 27.200,
	"3-1": 4.283,
	"3-2": 1.583,
	"3-3": 3.800,
	"3-4": 3.266,
	"3-5": 3.583,
	"3-6": 4.916,
	"3-7": 1.916,
	"3-8": 4.800,
	"3-9": 4.700,
	"3-10": 20.000,
	"3-11": 8.700,
	"3-12": 4.633,
	"3-13": 4.166,
	"3-14": 6.283,
	"3-15": 5.350,
	"3-16": 8.266,
	"3-17": 6.166,
	"3-18": 5.416,
	"3-19": 17.416,
	"3-20": 4.800,
	"3-21": 13.350,
	"3-22": 15.283,
	"3-23": 9.633,
	"3-24": 10.166,
	"3-25": 24.633,
	"3-A": 11.883,
	"3-B": 21.950,
	"3-C": 23.916,
	"3-D": 18.500,
	"4-1": 1.916,
	"4-2": 6.283,
	"4-3": 14.416,
	"4-4": 9.916,
	"4-5": 8.633,
	"4-6": 11.916,
	"4-7": 6.350,
	"4-8": 4.800,
	"4-9": 3.633,
	"4-10": 3.800,
	"4-11": 12.283,
	"4-12": 7.166,
	"4-13": 19.350,
	"4-14": 10.283,
	"4-15": 20.166,
	"4-16": 10.283,
	"4-17": 20.416,
	"4-18": 11.166,
	"4-19": 5.916,
	"4-20": 7.166,
	"4-21": 11.916,
	"4-22": 12.800,
	"4-23": 17.700,
	"4-24": 14.583,
	"4-25": 16.166,
	"4-A": 22.550,
	"4-B": 10.883,
	"4-C": 17.416,
	"4-D": 19.550,
	"5-1": 6.150,
	"5-2": 10.383,
	"5-3": 3.116,
	"5-4": 8.583,
	"5-5": 12.350,
	"5-6": 20.650,
	"5-7": 10.116,
	"5-8": 7.616,
	"5-9": 16.883,
	"5-10": 8.750,
	"5-11": 10.283,
	"5-12": 5.616,
	"5-13": 16.800,
	"5-14": 10.916,
	"5-15": 14.616,
	"5-16": 9.916,
	"5-17": 8.150,
	"5-18": 11.550,
	"5-19": 8.583,
	"5-20": 10.250,
	"5-21": 19.816,
	"5-22": 11.983,
	"5-23": 5.200,
	"5-24": 5.950,
	"5-25": 46.516
}

# Called when the node enters the scene tree for the first time.
func _ready():
	var starting_savefile = save_file_used
	save_file_used = 4
	save_variables()
	save_file_used = starting_savefile
	load_variables()
	
	# Prøver å finne ut hvorfor Explo-1 ikke lagres... noen ganger sier den at den er completed, men ikke alle andre ganger
	for level in levels_completed:
		if level.id == "Explo-1":
			print("here's what we have",level)
	
	
	Events.pls_player_died.connect(up_the_death)
	

	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func up_the_death():
	deaths += 1

func up_the_johnnies():
	johnnies += 1


func find_level(level_id) -> Dictionary:
	# finner banen med id = level_id
	#print(levels_completed)
	for level in levels_completed:
		if level.id == level_id:
			return level
	return {}

func update_level_to(updated_level):
	#{"id": string, "title": string, "completed": bool, "best_time": time, "johnny_collected": bool}
	print(updated_level)
	for level in levels_completed:
		
		if level.id == updated_level.id:
			print("ye we are here...", level)
			if updated_level.completed:
				print("it should be completing...", level.completed, updated_level.completed)
				print("what we have here:", level)
				if updated_level.johnny_collected:
					level.johnny_collected = true
				if !level.completed:
					print("and we are completing........")
					level.completed = updated_level.completed
					level.best_time = updated_level.best_time
				elif updated_level.best_time < level.best_time:
					level.best_time = updated_level.best_time
				
				#set challenges
				if Settings.no_walking and not Settings.constant_throwing and not Settings.zero_gravity:
					level.no_walking = true
				if Settings.constant_throwing and not Settings.no_walking and not Settings.zero_gravity:
					level.constant_throwing = true
				if Settings.no_walking and Settings.constant_throwing and not Settings.zero_gravity:
					level.perfection = true
				if Settings.zero_gravity:
					level.zero_gravity = true
				
			return


	updated_level["no_walking"] = false
	updated_level["constant_throwing"] = false
	updated_level["perfection"] = false
	updated_level["zero_gravity"] = false
	print("we are putting it back in!")
	levels_completed.append(updated_level)

func delete_saved_level(level_victim_id):
	#var test_array = [{id = "shoop", thingy = 35}, {id = "sheep", thingy = 12}]
	for level in levels_completed:
		if level.id == level_victim_id:
			#print(levels_completed)
			levels_completed.erase(level)
			print("Level deleted: ", level)
			#print("################################ ", levels_completed, " #########################")
			


func up_the_keys(level_id: String):
	var key_taken = false
	for level in level_keys:
		if level == level_id:
			print("denne er her allerede")
			key_taken = true
	if key_taken:
		print("key er tatt, gjør ingenting")
	else:
		print("dette er en ny key, la oss lagre den!")
		#keys_collected += 1
		level_keys.append(level_id)

# Returnerer "diamond" eller "gold" hvis tiden er under diamond eller gold
func compare_time_to_gd(the_time: float, the_level: String) -> String:
	# Når man ikke har klart en bane er time -1, så vi må skjekke at den ikke er det
	if the_time < 0:
		return ""
	if diamond_times.has(the_level):
		var dia_time = diamond_times[the_level]
		if the_time < dia_time:
			return "diamond"
			
	if gold_times.has(the_level):
		var gol_time = gold_times[the_level]
		if the_time < gol_time:
			return "gold"
	
	return ""

	


func get_savefile_info(picked_file: int) -> Array:
	var file
	if picked_file == 1:
		if not FileAccess.file_exists(save_path):
			print('Welp, no save when getting ¯\\_ツ)_/¯')
			return [0, 0]
		else:
			file = FileAccess.open(save_path, FileAccess.READ)
	elif picked_file == 2:
		if not FileAccess.file_exists(save_path_2):
			print('Welp, no save when getting ¯\\_ツ)_/¯')
			return [0, 0]
		else:
			file = FileAccess.open(save_path_2, FileAccess.READ)
	elif picked_file == 3:
		if not FileAccess.file_exists(save_path_3):
			print('Welp, no save when getting ¯\\_ツ)_/¯')
			return [0, 0]
		else:
			file = FileAccess.open(save_path_3, FileAccess.READ)
	else:
		return [0, 0]
	
	var stored_all_time = all_time
	all_time = file.get_var()
	var gotten_all_time = all_time
	all_time = stored_all_time
	
	var stored_deaths = deaths
	deaths = file.get_var()
	var gotten_deaths = deaths
	deaths = stored_deaths
	
	return [gotten_all_time, gotten_deaths]
	

func delete_savefile(picked_file):
	#if picked_file == 1 and FileAccess.file_exists(save_path):
	save_file_used = 4
	load_variables()
	save_file_used = picked_file
	save_variables()
		#DirAccess.remove_absolute(save_path)
	#elif picked_file == 2 and FileAccess.file_exists(save_path_2):
		#DirAccess.remove_absolute(save_path_2)
	#elif picked_file == 3 and FileAccess.file_exists(save_path_3):
		#DirAccess.remove_absolute(save_path_3)
	
func copy_savefile(doubler_file: int, gonner_file: int):
	save_file_used = doubler_file
	load_variables()
	save_file_used = gonner_file
	save_variables()
	


# Saver variables til variable.save
func save_variables():
	var file
	if save_file_used == 1:
		file = FileAccess.open(save_path, FileAccess.WRITE)
	if save_file_used == 2:
		file = FileAccess.open(save_path_2, FileAccess.WRITE)
	elif save_file_used == 3:
		file = FileAccess.open(save_path_3, FileAccess.WRITE)
	elif save_file_used == 4:
		file = FileAccess.open(save_path_default, FileAccess.WRITE)
	file.store_var(all_time)
	file.store_var(deaths)
	file.store_var(johnnies)
	file.store_var(keys_collected)
	file.store_var(level_keys)
	#file.store_var(johnny_mode)
	file.store_var(character_id)
	file.store_var(johnny_activated)
	file.store_var(levels_completed)
	file.store_var(opened_johnny_gate)
	file.store_var(opened_w5_gate)
	file.store_var(opened_speed_gate)
	file.store_var(end_time)
	file.store_var(end_deaths)
	file.store_var(all_levels_time)
	file.store_var(all_levels_deaths)
	file.store_var(bushy_activated)
	file.close()
	#print(levels_completed)

# Loader variables fra variable.save
func load_variables():
	var file
	if save_file_used == 2:
		if not FileAccess.file_exists(save_path_2):
			print('Welp, no save here ¯\\_ツ)_/¯')
			return
		else:
			file = FileAccess.open(save_path_2, FileAccess.READ)
	elif save_file_used == 3:
		if not FileAccess.file_exists(save_path_3):
			print('Welp, no save here ¯\\_ツ)_/¯')
			return
		else:
			file = FileAccess.open(save_path_3, FileAccess.READ)
	elif save_file_used == 1:
		if not FileAccess.file_exists(save_path):
			print('Welp, no save here ¯\\_ツ)_/¯')
			return
		else:
			file = FileAccess.open(save_path, FileAccess.READ)
	elif save_file_used == 4:
		if not FileAccess.file_exists(save_path_default):
			print('Welp, no save here ¯\\_ツ)_/¯')
			return
		else:
			file = FileAccess.open(save_path_default, FileAccess.READ)
	else:
		return
	
	all_time = file.get_var()
	deaths = file.get_var()
	johnnies = file.get_var()
	keys_collected = file.get_var()
	level_keys = file.get_var()
	#johnny_mode = file.get_var()
	character_id = file.get_var()
	johnny_activated = file.get_var()
	levels_completed = file.get_var()
	opened_johnny_gate = file.get_var()
	opened_w5_gate = file.get_var()
	opened_speed_gate = file.get_var()
	end_time = file.get_var()
	end_deaths = file.get_var()
	all_levels_time = file.get_var()
	all_levels_deaths = file.get_var()
	bushy_activated = file.get_var()
	
	#print(levels_completed)
	file.close()
