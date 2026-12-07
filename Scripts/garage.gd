extends StaticBody2D

@onready var interact_bubble: Area2D = $InteractBubble
@onready var garage: TileMap = $Garage

func _ready() -> void:
	interact_bubble.interact = _on_interact
	
func _on_interact():
	print("Car Unlocked")
	
