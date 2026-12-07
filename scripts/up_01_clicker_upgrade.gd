class_name Up01ClickerUpgrade
extends Upgrade

func _init() -> void:
	level = Game.ref.data.up_01_level
	title = "Clicker Upgrade"
	base_cost = 5
	calculate_cost()

func description() -> String:
	var _description : String = "Increases the amount of mana created by the clicker"
	_description += "\nEffects: +1 Mana per level"
	_description += "\nCost: %s" %cost
	return _description

func calculate_cost() -> void:
	cost = int(base_cost * pow(1.5, level))

func can_afford() -> bool:
	if HandlerMana.ref.mana() >= cost:
		return true
	return false

func level_up() -> void:
	var error : Error = HandlerMana.ref.consume_mana(cost)
	if not error:
		level += 1
		Game.ref.data.up_01_level = level
		calculate_cost()
		leveled_up.emit()
