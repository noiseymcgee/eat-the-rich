extends Node2D
@export var health = 3
@export var kill = false
@onready var health_label: Label = $HealthLabel

func _process(delta: float) -> void:
	health_label.text = var_to_str(health)
	if visible:
		scale += Vector2(0.25 * delta, 0.25 * delta)
	else:
		scale += Vector2(0.1 * delta, 0.1 * delta)
	if scale.x >= 7.25:
		kill = true
