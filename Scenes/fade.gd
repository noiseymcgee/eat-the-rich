extends ColorRect

func _ready() -> void:
	await get_tree().create_timer(0.5).timeout
	fade_from_black(2)
			
func fade_from_black(duration: float = 0.5) -> void:
	var tween := create_tween()
	tween.tween_property(self, "color:a", 0.0, duration)
	await tween.finished
	queue_free()
