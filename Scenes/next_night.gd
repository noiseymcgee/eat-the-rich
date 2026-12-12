extends Button
@onready var label: Label = $Label

func _ready() -> void:
	var data = PlayerStats.getData()
	data.Money = 0
	data.Ammo = 20
	data.BillsAmount += 250
	data.BillsPayed = 0
	data.NightNumber += 1
	if data.ZombieChance > 1:
		data.ZombieChance -= 0.2
	PlayerStats.saveData(data)
	label.text = "Night " + var_to_str(data.NightNumber)

func _on_pressed() -> void:
	
	
	get_tree().change_scene_to_file("res://Scenes/main_game.tscn")
