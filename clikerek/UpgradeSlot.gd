extends PanelContainer

signal buy_requested(upgrade: UpgradeItem, slot)
signal evolve_requested(upgrade: UpgradeItem, slot)

@onready var name_label: Label = $MarginContainer/HBoxContainer/InfoVBox/NameLabel
@onready var status_label: Label = $MarginContainer/HBoxContainer/InfoVBox/StatusLabel
@onready var buy_button: Button = $MarginContainer/HBoxContainer/ButtonsVBox/BuyButton
@onready var evolve_button: Button = $MarginContainer/HBoxContainer/ButtonsVBox/EvolveButton

var _upgrade: UpgradeItem

func _ready() -> void:
	buy_button.pressed.connect(func(): buy_requested.emit(_upgrade, self))
	evolve_button.pressed.connect(func(): evolve_requested.emit(_upgrade, self))

func setup(upgrade: UpgradeItem, _icon_path: String = "") -> void:
	_upgrade = upgrade
	refresh()

func refresh() -> void:
	if _upgrade == null:
		return
	buy_button.text = "Kup"
	name_label.text = _upgrade.item_name + " (Tier " + str(_upgrade.get_item_tier()) + ")"
	status_label.text = "Poziom: " + str(_upgrade.get_level()) + " | Koszt: " + str(snapped(_upgrade.get_current_cost(), 0.1))
	if _upgrade.get_item_tier() < 3:
		evolve_button.disabled = false
		evolve_button.text = "Ulepsz Tier (" + str(_upgrade.get_item_tier()) + " pkt)"
	else:
		evolve_button.disabled = true
		evolve_button.text = "MAX TIER"
