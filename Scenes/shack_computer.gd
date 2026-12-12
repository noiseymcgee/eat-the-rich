extends Node2D

@onready var computer_screen: Control = $ComputerDithered/ComputerScreen
@export var moneyText: Control
@export var leftArrowNode: Node2D
var billsAmount
@onready var progress_bar: ProgressBar = $ComputerDithered/ComputerScreen/ProgressBar
@onready var pay: AudioStreamPlayer = $Pay


func _ready() -> void:
	billsAmount = PlayerStats.getData().BillsAmount
	progress_bar.max_value = billsAmount

func _on_left_arrow_pressed() -> void:
	visible = false
	leftArrowNode.visible = true


func _on_bills_button_pressed() -> void:
	var plrData = PlayerStats.getData()
	var plrMoney = plrData.Money
	if plrMoney > 0:
		pay.play()
	
		plrData.BillsPayed += plrMoney
		plrData.Money = 0
		if plrData.BillsPayed >= billsAmount:
			get_tree().change_scene_to_file("res://Scenes/you_win.tscn")
		progress_bar.value = plrData.BillsPayed
		moneyText.find_child("MoneyLabel").text = "$0"

		PlayerStats.saveData(plrData)
