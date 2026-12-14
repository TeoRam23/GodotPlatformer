extends AudioStreamPlayer


const WIN_JINGLE = preload("uid://5nmjbi2fmn5d")



func _play_music(music: AudioStream, volume = 0.0):
	if stream == music:
		return
	
	stream = music
	volume_db = volume
	play()


func play_world_one_music():
	_play_music(WIN_JINGLE)
