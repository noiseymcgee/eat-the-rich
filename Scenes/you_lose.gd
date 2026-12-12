extends Control

@export var plrData = {
	"Money" = 0,
	"Ammo" = 50,
	"BillsAmount" = 1000,
	"BillsPayed" = 0,
	"NightNumber" = 1,
	"ZombieChance" = 5.0,
}
func _ready() -> void:
	PlayerStats.saveData(plrData)
