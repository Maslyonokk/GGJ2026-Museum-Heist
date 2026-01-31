extends CharacterBody2D

@onready var sprite_animation : AnimatedSprite2D = get_node("AnimatedSprite")

func _physics_process(delta: float) -> void:

	move_and_slide()


func _on_sprite_2d_animation_finished() -> void:
	pass # Replace with function body.


func _on_vase_area_body_entered(body: Node2D) -> void:
	sprite_animation.play()
