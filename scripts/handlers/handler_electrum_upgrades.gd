class_name HandlerElectrumUpgrades
extends Node

static var ref : HandlerElectrumUpgrades

func _enter_tree() -> void:
	if not ref:
		ref = self
		return
	
	queue_free()

signal upgrade_leveled_up(upgrade : Upgrade)

@onready var up_01_mana_generation : ElectrumUP01ManaGenerator = ElectrumUP01ManaGenerator.new()

func get_all_upgrades() -> Array[Upgrade]:
	return [
		up_01_mana_generation,
	]
