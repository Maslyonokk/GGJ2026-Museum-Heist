extends Area2D

@export var distraction_pos : Vector2

@onready var point : Node2D = get_node("/root/Node2D/GuardPath/PathFollow2D2/Point")

var patrolling : bool = true

func _process(delta: float) -> void:
	if point != null and patrolling:
		look_at(point.global_position)

func _on_button_button_down() -> void:
	patrolling = false
	if distraction_pos != null:
		look_at(distraction_pos)

func _on_button_button_up() -> void:
	patrolling = true
	rotation = 0
	
