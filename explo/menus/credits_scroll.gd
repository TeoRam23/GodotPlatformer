extends Node2D

var start_screen = load("res://explo/menus/start_screen.tscn")

@onready var credits_container: VBoxContainer = $CreditsContainer
@onready var auto_container: VBoxContainer = $CreditsContainer/AutoContainer

@onready var title_label: Label = $TitleLabel
@onready var name_label: Label = $NameLabel
@onready var pad_small: Label = $PadSmall
@onready var pad_big: Label = $PadBig

@onready var skip_button: Button = $SkipButton

@onready var splodey_label_1: Label = $CreditsContainer/SplodeyLabel1
@onready var splodey_label_2: Label = $CreditsContainer/SplodeyLabel2

var scroll_speed := 0.5
var scroll_speed_fast := 4.0

var credits_length = 360

var credits_array = [
	["Made by:",
	"TK"
	],
	["Game Design",
	'Daniel "Frozendoze" Rodermel',
	'Liam "Kage" Collins'
	],
	["Level Design",
	'Liam "Kage" Collins'
	],
	["Programming",
	"TK"
	],
	["Art Director",
	"TK"
	],
	["Sound Design",
	"TK"
	],
	["Music",
	"The Bishop",
	"https://itsthebishop.itch.io/"
	],
	["Tools Used",
	"Godot Engine",
	"Gimp",
	"Aseprite",
	"bfxr.net",
	"Audacity",
	"Sketchbook",
	"beepbox.co"
	],
	["Special Thanks",
	"Send It Studios - Made Splodey",
	"Squeeks - Reference Video",
	"Mount Pinecone - Reference Video",
	"Kain - Reference Video",
	"OTK - Revealed Splodey",
	"Heartbeast - Godot Tutorials",
	"NOT YOU! - Didn't do Anything"
	],
	
]

var scrolling := false
var fading_away := false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	MusicPlayer.play_credits_music()
	
	for item in credits_array:
		set_up_section(item)
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_pressed("start") or Input.is_action_pressed("musL"):
		credits_container.position.y -= scroll_speed_fast
		scrolling = true
	if scrolling:
		credits_container.position.y -= scroll_speed
	
	if credits_container.global_position.y + credits_container.size.y < 120.0 and not fading_away:
		print("starting fade")
		fading_away = true
		await MusicPlayer.fade_out_music()
		await get_tree().create_timer(1.5).timeout
		get_tree().change_scene_to_packed(start_screen) 
	#if credits_container.global_position.y + credits_container.size.y < 0:
	
	if (Input.is_action_just_pressed("start") or Input.is_action_just_pressed("musL") or Input.is_action_just_pressed("cancel")) \
			and skip_button.visible == false:
		print("doin thin")
		skip_button.visible = true
		var tween = get_tree().create_tween()
		tween.tween_property(skip_button, "modulate", Color(1.0, 1.0, 1.0, 1.0), 0.5)


func set_up_section(section_array: Array) -> void:
	var new_title = title_label.duplicate()
	new_title.text = section_array[0]
	auto_container.add_child(new_title)
	var new_padding = pad_small.duplicate()
	auto_container.add_child(new_padding)
	
	var index = 0
	for item in section_array:
		if index != 0:
			var new_name = name_label.duplicate()
			new_name.text = item
			auto_container.add_child(new_name)
		index += 1
	
	var new_padder = pad_big.duplicate()
	auto_container.add_child(new_padder)
	


func _on_skip_button_pressed() -> void:
	#print("ye i work")
	get_tree().change_scene_to_packed(start_screen) 


func _on_start_timer_timeout() -> void:
	scrolling = true


func _on_label_timer_1_timeout() -> void:
	splodey_label_1.modulate.a = 1


func _on_label_timer_2_timeout() -> void:
	splodey_label_2.modulate.a = 1
