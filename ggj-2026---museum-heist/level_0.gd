extends Node2D

@export var move_speed = 150
@export var move_speed_guard = 100

@onready var ui_gameover_background : ColorRect = get_node("Control/GameOverBackground")
@onready var ui_gameover : VBoxContainer = get_node("Control/GameOverScreen")
@onready var ui_gamewon : VBoxContainer = get_node("Control/GameWonScreen")

@onready var laser = get_node("LaserEmitterSprite/Sprite2D")
@onready var elbox :Sprite2D = get_node("ElectricalBoxSprite")
@onready var vase_display :AnimatedSprite2D = get_node("VaseDisplay")


var robber_moving = true
var guard_moving = true

var robber_seen = false
var robber_tresspassing = false

#Make the robber follow the path
func _physics_process(delta: float) -> void:
	if robber_moving:
		$RobberPath/PathFollow2D.progress += move_speed * delta
	if guard_moving:
		$GuardPath/PathFollow2D.progress += move_speed_guard * delta
	
	if $RobberPath/PathFollow2D.progress_ratio > 0.99:
		robber_moving = false



# Announcement button
# Rotation indicates sounds playing for now
func _on_button_button_down() -> void:
	$speaker.set_rotation(5)
	guard_moving = false

func _on_button_button_up() -> void:
	$speaker.set_rotation(0)
	guard_moving = true


func _on_sprite_2d_2_body_entered(body: Node2D) -> void:
	if body.is_in_group("Robber"):
		robber_seen = true
		print("robber visible")
		if robber_tresspassing:
			game_over()

func _on_sprite_2d_2_body_exited(body: Node2D) -> void:
	if body.is_in_group("Robber"):
		robber_seen = false
		print("robber not visible")

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("Robber"):
		robber_tresspassing = true
		print("robber tresspassing")
		if robber_seen:
			game_over()

func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.is_in_group("Robber"):
		robber_tresspassing = false
		laser.visible = false
		elbox.frame = 0
		print("robber not tresspassing")

func game_over() -> void:
	robber_moving = false
	guard_moving = false
	ui_gameover.visible = true
	ui_gameover_background.visible = true

func game_won() -> void:
	robber_moving = false
	guard_moving = false
	ui_gamewon.visible = true
	ui_gameover_background.visible = true

func _on_restart_button_pressed() -> void:
	get_tree().reload_current_scene()

func _on_vase_area_body_entered(body: Node2D) -> void:
	if body.is_in_group("Robber"):
		robber_tresspassing = true
		vase_display.play("break")
		game_won()
	
