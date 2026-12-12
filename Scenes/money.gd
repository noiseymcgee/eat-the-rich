extends Control
@onready var money_label: Label = $MoneyLabel

var lastMoney = 0


func _process(_delta: float) -> void:
	var data = PlayerStats.getData()
	if data.Money > lastMoney:
		money_label.text = "$" + var_to_str(data.Money)
	lastMoney = data.Money
func _on_player_stats_update_money_text(money: Variant) -> void:
	money_label.text = "$" + var_to_str(money)
