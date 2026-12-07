class_name HandlerMana
extends Node

static var ref : HandlerMana

func _enter_tree() -> void:
	if not ref:
		ref = self
		return
	
	queue_free()

signal mana_created(quantity : int)

signal mana_consumed(quantity : int)

func mana() -> int:
	return Game.ref.data.mana

func create_mana(quantity : int) -> void:
	Game.ref.data.mana += quantity
	mana_created.emit(quantity)

func consume_mana(quantity : int) -> Error:
	if quantity > Game.ref.data.mana:
		return Error.FAILED
		
	Game.ref.data.mana -= quantity
	mana_consumed.emit(quantity)
	return Error.OK

func trigger_clicker() -> void:
	var quantity : int = 1
	quantity += Game.ref.data.up_01_level
	create_mana(quantity)
