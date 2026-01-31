extends CharacterBody2D

@export var distraction_pos: Vector2



func _physics_process(delta: float) -> void:
	pass
	


# Turn the flashlight towards the distraction, t show where the guard is looking
#func _on_button_button_down() -> void:
	#if distraction_pos != null:
		#$Flashlight.look_at(distraction_pos)
#
# Return to looking forward
#func _on_button_button_up() -> void:
	#$Flashlight.rotation=0
	
