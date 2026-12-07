extends Node2D

@onready var car: AudioStreamPlayer2D = $car
@onready var ksink: AudioStreamPlayer2D = $Ksink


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

func sound_delay() -> void:
	if not play_sound:
		return
	
	play_sound = false
	car.play()
	ksink.play()
	await get_tree().create_timer(5.0).timeout
	play_sound = true
