extends Node2D

@export var rightArrowNode: Node2D
@export var slotsActive = false
@onready var slot_machine: Node2D = $SlotMachine
@onready var slots_tutorial: Label = $slotsTutorial

func _ready() -> void:
	if PlayerStats.getData().NightNumber == 1:
		slots_tutorial.visible = true


func _on_right_arrow_pressed() -> void:
	if slot_machine.randomizing == false:
		visible = false
		rightArrowNode.visible = true


func _on_visibility_changed() -> void:
	if visible == true:
		await get_tree().create_timer(0.5).timeout
		slotsActive = true
	else:
		slotsActive = false
