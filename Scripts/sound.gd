extends Node2D

@onready var car: AudioStreamPlayer2D = $car
@onready var ksink: AudioStreamPlayer2D = $Ksink
@onready var tsink: AudioStreamPlayer2D = $Tsink
@onready var toylet: AudioStreamPlayer2D = $Toylet
@onready var shower: AudioStreamPlayer2D = $Shower
@onready var cabi: AudioStreamPlayer2D = $cabi
@onready var pc: AudioStreamPlayer2D = $PC
@onready var sleep: AudioStreamPlayer2D = $sleep
@onready var tele: AudioStreamPlayer2D = $Tele
@onready var stove: AudioStreamPlayer2D = $stove
@onready var fridge_one: AudioStreamPlayer2D = $fridgeOne
@onready var fridge_two: AudioStreamPlayer2D = $fridgeTwo
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer


var volume = -10
var play_sound: bool = true

func _ready() -> void:
	AudioServer.set_bus_volume_db(0,volume)
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("interact"):
		sound_delay()
		#sound.play()
		#soundtwo.play()
	if Input.is_action_just_pressed("quit"): get_tree().quit()
	if Input.is_action_just_pressed("mute"):
		audio_stream_player.stream_paused = !audio_stream_player.stream_paused

func sound_delay() -> void:
	if not play_sound:
		return
	
	play_sound = false
	car.play()
	ksink.play()
	pc.play()
	sleep.play()
	tsink.play()
	toylet.play()
	shower.play()
	cabi.play()
	sleep.play()
	tele.play()
	stove.play()
	fridge_one.play()
	fridge_two.play()
	await get_tree().create_timer(5.0).timeout
	play_sound = true





func _on__switch_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/interior_futuristic.tscn")
	
	
	


func _on_audio_stream_player_finished() -> void:
	audio_stream_player.play()
