extends Control


@export var plrData = {
	"Money" = 0,
	"Ammo" = 30,
	"BillsAmount" = 500,
	"BillsPayed" = 0,
	"NightNumber" = 1,
	"ZombieChance" = 10.0,
}

func _ready() -> void:
	PlayerStats.saveData(plrData)

func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/main_game.tscn")
