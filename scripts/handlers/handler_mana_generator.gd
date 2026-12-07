class_name HandlerManaGenerator
extends Node

static var ref : HandlerManaGenerator

func _enter_tree() -> void:
	if not ref:
		ref = self
		return
	
	queue_free()

@export var timer : Timer

func _ready() -> void:
	if Game.ref.data.up_01_level:
		timer.start()
		return
		
	HandlerElectrumUpgrades.ref.upgrade_leveled_up.connect(watch_for_upgrades_level_up)

func _on_timer_timeout() -> void:
	HandlerMana.ref.create_mana(1)
	
func watch_for_upgrades_level_up(upgrade : Upgrade) -> void:
	if upgrade == HandlerElectrumUpgrades.ref.up_01_mana_generation: 
		timer.start()
		HandlerElectrumUpgrades.ref.upgrade_leveled_up.disconnect(watch_for_upgrades_level_up)
