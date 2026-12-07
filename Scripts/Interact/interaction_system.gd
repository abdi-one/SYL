extends Node2D


@onready var interaction_text: Label = $InteractionText
var current_interactions := []
var can_interact := true

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("interact") and can_interact:
		if current_interactions:
			can_interact = false
			interaction_text.hide()
			
			await current_interactions[0].interact.call()
			
			can_interact = true

func _process(_delta: float) -> void:
	if current_interactions and can_interact: 
		current_interactions.sort_custom(_sort_by_nearest)
		if current_interactions[0].is_interactable:
			interaction_text.text = current_interactions[0].interact_name
			interaction_text.show()
	else:
		interaction_text.hide()

func _sort_by_nearest(area1, area2):
	var area1_distance = global_position.distance_to(area1.global_position)
	var area2_distance = global_position.distance_to(area2.global_position)
	return area1_distance < area2_distance

func _on_interact_area_area_entered(area: Area2D) -> void:
	current_interactions.push_back(area)


func _on_interact_area_area_exited(area: Area2D) -> void:
	current_interactions.erase(area)
