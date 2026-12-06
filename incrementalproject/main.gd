extends Control
@onready var mine_label: Label = $MarginContainer/PanelContainer/MarginContainer/HBoxContainer/Minespace/MarginContainer2/Label
@onready var upgrade_button: Button = $MarginContainer/PanelContainer/MarginContainer/HBoxContainer/Upgrades/VBoxContainer/MarginContainer/UpgradeButton
@onready var upgrade_button_2: Button = $MarginContainer/PanelContainer/MarginContainer/HBoxContainer/Upgrades/VBoxContainer/MarginContainer2/UpgradeButton2
@onready var upgrade_button_3: Button = $MarginContainer/PanelContainer/MarginContainer/HBoxContainer/Upgrades/VBoxContainer/MarginContainer3/UpgradeButton3


var iron: int = 0:
	set(value):
		iron = value
		_update_ui()
var mine_upgrade_1 = false
var mine_upgrade_2 = false
var mine_upgrade_3 = false
var mine_visible_1
var mine_visible_2
var mine_visible_3


func _update_ui() -> void:
	mine_label.text = "Iron Amount: " + str(iron)
	
	if iron >= 35:
		upgrade_button.visible = true
		
	if iron >= 75:
		upgrade_button_2.visible = true
		
	if iron >= 150:
		upgrade_button_3.visible = true

func _on_mine_button_pressed() -> void:
	if mine_upgrade_3 == true:
		iron += 4
		return
	if mine_upgrade_2 == true:
		iron += 3
		return
	if mine_upgrade_1 == true:
		iron += 2
		return
	iron += 1

func _on_upgrade_button_pressed() -> void:
	if iron >= 50:
		iron -= 50
		_update_ui()
		mine_upgrade_1 = true
		upgrade_button.disabled = true	

func _on_upgrade_button_2_pressed() -> void:
	if iron >= 100:
		iron -= 100
		_update_ui()
		mine_upgrade_2 = true
		upgrade_button_2.disabled = true	

func _on_upgrade_button_3_pressed() -> void:
	if iron >= 200:
		iron -= 200
		_update_ui()
		mine_upgrade_3 = true
		upgrade_button_3.disabled = true	
