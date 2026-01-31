extends Node2D

@onready var pathFollow : PathFollow2D = get_parent()

@export var sweepSpeed : float = 140.0
@export var sweepArc : float = 110.0

var sweepingRight : bool = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pathFollow.progress_ratio = %CharacterBody2D.get_parent().progress_ratio + 0.15
	pathFollow.v_offset = 35


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if sweepingRight:
		pathFollow.v_offset -= sweepSpeed * delta
		if pathFollow.v_offset <= -sweepArc:
				sweepingRight = false
	if !sweepingRight:
			pathFollow.v_offset += sweepSpeed * delta
			if pathFollow.v_offset >= sweepArc:
				sweepingRight = true
	pathFollow.progress += 100 * delta
	
