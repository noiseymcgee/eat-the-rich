extends Sprite2D

@onready var ray: RayCast2D = $RayCast2D
@onready var shack_window: Node2D = $".."
@onready var gun: AudioStreamPlayer = $Gun
@onready var gun_click: AudioStreamPlayer = $GunClick
const GUN_SHOT_DITHER = preload("uid://c54cfh03kinpu")
const GUN_IDLE_DITHERED = preload("uid://bqrqsswuiynbw")
@onready var gun_tutorial: Label = $gunTutorial



func _input(event: InputEvent) -> void:
	var data = PlayerStats.getData()
	
	if event.is_action_pressed("shoot_gun") and shack_window.visible :
		if data.Ammo > 0: 
			await get_tree().create_timer(0).timeout
			if visible == true:
				
				ray.force_raycast_update()
				var collider = ray.get_collider()
				
				
				if collider and collider.is_in_group("enemy"):
					if gun_tutorial.visible:
						gun_tutorial.visible = false
					gun.play()
					data.Ammo -= 1
					texture = GUN_SHOT_DITHER
					print(collider)
					collider.health -= 1
					if collider.health <= 0:
						collider.queue_free()
						
						data.Money += 5
						PlayerStats.saveData(data)
						PlayerStats.setMoneyText()
		else:
			gun_click.play()
		
	if event is InputEventMouseMotion:
		ray.target_position = (get_global_mouse_position() - ray.global_position) / 6
	if event.is_action_released("shoot_gun"):
		texture = GUN_IDLE_DITHERED
