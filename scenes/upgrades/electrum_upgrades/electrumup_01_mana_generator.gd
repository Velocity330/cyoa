class_name ElectrumUP01ManaGenerator
extends Upgrade

var max_level : int = 1

func _init() -> void:
	level = Game.ref.data.electrum_upgrades.up_01_mana_generation_level
	title = "Alchemize Ore"
	base_cost = 1
	calculate_cost()

func description() -> String:
	var text : String = "Alchemize ore to start generating Mana."
	text += "\n[b]Effect :[/b] passive Mana generation"
	text += "\n[b]Cost :[/b] %s Electrum" %cost
	return text

func calculate_cost() -> void:
	cost = base_cost

func can_afford() -> bool:
	if level >= max_level:
		return false
	if Game.ref.data.electrum >= cost:
		return true
	else:
		return false

func level_up() -> void:
	if level >= max_level:
		return

	var error : Error = HandlerElectrum.ref.consume_electrum(cost)

	if error:
		return

	level += 1 
	Game.ref.data.electrum_upgrades.up_01_mana_generation_level = true
	
	leveled_up.emit()
	HandlerElectrumUpgrades.ref.upgrade_leveled_up.emit(self)
