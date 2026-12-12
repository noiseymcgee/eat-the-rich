extends Node

@export var plrData = {
	"Money" = 0,
	"Ammo" = 25,
	"BillsAmount" = 500,
	"BillsPayed" = 0,
	"NightNumber" = 1,
	"ZombieChance" = 8.0,
}




func getData():
	return plrData
	
func saveData(data: Dictionary):
	plrData = data

func setMoneyText():
	print("emit signal")
	#updateMoneyText.emit(plrData.Money)
