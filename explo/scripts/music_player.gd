extends AudioStreamPlayer

@onready var timer: Timer = $Timer

const WORLD_ONE_1 = preload("uid://uoqsba68tobr")
const WORLD_ONE_2 = preload("uid://c8thoxls7m5ns")
const WORLD_TWO_1 = preload("uid://gq7opmlonsld")
const WORLD_TWO_2 = preload("uid://c35nr7rlng0qy")
const WORLD_THREE_1 = preload("uid://b1gop5nx6dppx")
const WORLD_THREE_2 = preload("uid://b0hr6mdx0x23b")
const WORLD_FOUR_1 = preload("uid://cl8m6lyhe7slw")
const WORLD_FOUR_2 = preload("uid://cb2m61smkotil")
const WORLD_FIVE_1 = preload("uid://tn0lqjaqaj82")
const WORLD_FIVE_2 = preload("uid://cr317ye8w3ftf")
const WORLD_BONUS = preload("uid://c6sk582gabc3k")
const JOHNNY_APPEAR = preload("uid://d2gl0ef1ibfkx")


var current_level_id := "1-0"

func _ready() -> void:
	play()

func play_world_music(level_id: String):
	if level_id == current_level_id:
		return
	var world_number := int(level_id.split()[0])
	var current_world_number := int(current_level_id.split()[0])
	
	var music_track_1: AudioStream
	var music_track_2: AudioStream
	var volume_1 := 0.0
	var volume_2 := 0.0
	

	if world_number == 2:
		music_track_1 = WORLD_TWO_1
		music_track_2 = WORLD_TWO_2
		volume_1 = -27.0
		volume_2 = -24.0
	elif world_number == 3:
		music_track_1 = WORLD_THREE_1
		music_track_2 = WORLD_THREE_2
		volume_1 = -24.0
		volume_2 = -27.0
	elif world_number == 4:
		music_track_1 = WORLD_FOUR_1
		music_track_2 = WORLD_FOUR_2
		volume_1 = -27.0
		volume_2 = -24.0
	elif world_number == 5:
		music_track_1 = WORLD_FIVE_1
		music_track_2 = WORLD_FIVE_2
		volume_1 = -24.0
		volume_2 = -24.0
	else:
		# Bruker else for verden 1 slik at baner som ikke har dedikert verden får verden 1 sanger
		music_track_1 = WORLD_ONE_1
		music_track_2 = WORLD_ONE_2
		volume_1 = -18.0
		volume_2 = -27.0
	
	
	if world_number == current_world_number:
		# hvis timer er ute bytter vi til den andre musikken til verdenen
		if timer.time_left <= 0:
			if stream == music_track_1:
				stream = music_track_2
				volume_db = volume_2
			else:
				stream = music_track_1
				volume_db = volume_1
			timer.start()
			play()
	# hvis vi har nettopp kommet inn i verdenen, spiller vi den første musikken
	else:
		stream = music_track_1
		volume_db = volume_1
		timer.start()
		play()
		
	current_level_id = level_id
	


func _play_music(music: AudioStream, volume = 0.0):
	current_level_id = "1-0"
	timer.start()
	
	if stream == music:
		return
	stream = music
	volume_db = volume
	play()



func play_hub_music():
	_play_music(WORLD_ONE_1, -18.0)

func play_bonus_music():
	_play_music(WORLD_BONUS, -27.0)

func play_johnny_music():
	_play_music(JOHNNY_APPEAR, -27.0)

func play_credits_music():
	_play_music(WORLD_TWO_2, -24.0)

func fade_out_music():
	var tween = get_tree().create_tween().set_parallel(true)
	tween.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
	tween.tween_property(self,"volume_linear", 0, 2.0)
	await tween.finished
	return
