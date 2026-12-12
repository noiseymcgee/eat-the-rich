extends Node2D


var mouseIn = false
var activated = false
@onready var slots_node: Node2D = $SlotsNode
@onready var shack_slots: Node2D = $".."
@onready var reactivate_slots_timer: Timer = $ReactivateSlotsTimer
@onready var slot_machine_sound: AudioStreamPlayer = $slotMachineSound
@onready var random_slot_timer: Timer = $RandomSlotTimer

@onready var lever: AudioStreamPlayer = $lever
@export var randomizing = false
@export var tutorial: Label
@onready var slot_machine_sprite: AnimatedSprite2D = $SlotMachineSprite

var dataTypes = {
	"Money" ={  
	"Name" = "Money", 
	"Texture" = "uid://837k5kfhvsnp", 
	"ID" = 0, 
	"Type" = "money",
	"Value" = 50},
	
	"Coin" = {  
	"Name" = "Coin", 
	"Texture" = "uid://0twkldglmijl", 
	"ID" = 1, 
	"Type" = "money",
	"Value" = 10},
	
	"Bullets" = {  
	"Name" = "Bullets", 
	"Texture" = "uid://bum6j4o3veej7", 
	"ID" = 2, 
	"Type" = "bullets",
	"Value" = 10},
}






func _on_reactivate_slots_timer_timeout() -> void:
	slot_machine_sprite.play("reset")
	for i in slots_node.get_children():
		i.texture = null
	await slot_machine_sprite.animation_finished
	activated = false
	
	




func _on_button_pressed() -> void:
	if not activated and visible:
		activated = true
		randomizing = true
		tutorial.visible = false
		slot_machine_sprite.play("activate")
		lever.play()
		await slot_machine_sprite.animation_finished
		slot_machine_sound.pitch_scale = randf_range(0.75, 1.25)
		slot_machine_sound.play()
		random_slot_timer.start()
		
		while randomizing:
			for slot in slots_node.get_children():
				var data = dataTypes.values()[randi_range(0, 2)]
				slot.texture = load(data.Texture)
			await get_tree().create_timer(0.1).timeout
		slot_machine_sound.stop()
		
		var slots = [0, 1, 2]
		for i in slots:
			var data = dataTypes.values()[randi_range(0, 2)]
			slots[i] = data
			var slotSprite = slots_node.get_child(i)
			slotSprite.texture = load(data.Texture)
		
		for i in slots:

			var counter = 0
			var plrData = PlayerStats.getData()
			for j in slots:

				if j.ID == i.ID:
					counter += 1
			print(counter)
			if i.Type == "money":
				
				if counter == 2:
					plrData.Money += i.Value
				elif counter == 3:
					plrData.Money += i.Value * 5
			elif i.Type == "bullets":
				if counter == 2:
					plrData.Ammo += i.Value
				elif counter == 3:
					plrData.Ammo += i.Value * 2
			PlayerStats.saveData(plrData)
		print(slots)
		reactivate_slots_timer.start()


func _on_random_slot_timer_timeout() -> void:
	randomizing = false
