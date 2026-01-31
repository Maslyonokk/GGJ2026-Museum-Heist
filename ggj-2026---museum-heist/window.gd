extends StaticBody2D

@onready var sprite : AnimatedSprite2D = get_node("AnimatedSprite2D")
@onready var sound_sprite : Sprite2D = get_node("SoundCircle")


func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton:
		print("window clicked")
		sprite.play()
		
