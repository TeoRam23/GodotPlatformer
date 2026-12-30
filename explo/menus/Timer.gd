extends Label

@export var all_timer = false

var time_elapsed = 0.0
var time_stop = false

# Called when the node enters the scene tree for the first time.
func _ready():
	Events.pls_player_died.connect(stop_time)
	Events.level_completed.connect(stop_time)
	Events.pls_general_leaving.connect(stop_time)
	Events.pls_enter_extra.connect(stop_time)
	Events.pls_start_delay_finished.connect(start_time)
	if all_timer:
		time_elapsed = VariableManager.all_time
	if Settings.start_delay:
		time_stop = true
		update_time(0.0, false)



func _process(delta):
	if !time_stop:
		update_time(delta, true)


func update_time(delta: float, actually_update: bool):
	if actually_update:
		time_elapsed += delta
	#time_elapsed += 0.01666666666667
	var show_time = snappedf(time_elapsed, 0.01666666666667)
	var minutes = int(floor(show_time * 0.01666666666667)) % 60
	var hours = int(floor(show_time / 3600))
	var seconds = int(show_time) % 60
	var millis = (show_time - floor(show_time)) * 1000
	var time_text = "%02d:%02d.%03d" % [minutes, seconds, millis]
	if hours:
		time_text = str(int(hours))+":" + time_text
	text = str(time_text)

func stop_time():
	if all_timer:
		VariableManager.all_time = time_elapsed
		VariableManager.save_variables()
	time_stop = true
func start_time():
	time_stop = false
