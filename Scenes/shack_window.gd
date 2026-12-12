extends Node2D
@onready var zombie_kill: AnimatedSprite2D = $ZombieKill
var loaded = false
const ZOMBIE = preload("uid://bxeuuw3v64c0e")
@onready var zombies: Node2D = $Zombies
@export var spawnY = 389.0
@export var rightArrowNode: Node2D
@export var leftArrowNode: Node2D
@onready var gun: AudioStreamPlayer = $Pistol/Gun
@onready var zombieChance = PlayerStats.getData().ZombieChance
@onready var night_ambience: AudioStreamPlayer = $NightAmbience
@onready var gun_tutorial: Label = $Pistol/gunTutorial

func _ready() -> void:
	if PlayerStats.getData().NightNumber == 1:
		await get_tree().create_timer(5).timeout
		gun_tutorial.visible = true
		var newZombie = ZOMBIE.instantiate()
		zombies.add_child(newZombie)
		newZombie.position = Vector2(randi_range(258, 883), spawnY)
		
	while true:
		if randi_range(1, zombieChance) == 1:
			var newZombie = ZOMBIE.instantiate()
			zombies.add_child(newZombie)
			newZombie.position = Vector2(randi_range(258, 883), spawnY)
		await get_tree().create_timer(1).timeout


func _on_left_arrow_pressed() -> void:
	if zombie_kill.visible == false:
		gun.stop()
		visible = false
		leftArrowNode.visible = true
	


func _on_right_arrow_pressed() -> void:
	if zombie_kill.visible == false:
		gun.stop()
		visible = false
		rightArrowNode.visible = true


func _on_visibility_changed() -> void:
	if loaded == false:
		await get_tree().create_timer(1).timeout
		loaded = true
	if visible:
		night_ambience.volume_db = 0
		for zombie in zombies.get_children():
			if zombie.kill == true:
				zombie_kill.visible = true
				zombie_kill.play("default")
				zombie_kill.find_child("Sound").play()
				await zombie_kill.find_child("Sound").finished
				get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
	else:
		night_ambience.volume_db = -25
