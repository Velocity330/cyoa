class_name HandlerElectrum
extends Node

static var ref : HandlerElectrum

func _enter_tree() -> void:
	if not ref:
		ref = self
		return
	
	queue_free()

signal electrum_created(quantity : int)

signal electrum_consumed(quantity : int)

func electrum() -> int:
	return Game.ref.data.electrum

func create_electrum(quantity : int) -> void:
	Game.ref.data.electrum += quantity
	electrum_created.emit(quantity)

func consume_electrum(quantity : int) -> Error:
	if quantity > Game.ref.data.electrum:
		return Error.FAILED
	Game.ref.data.electrum -= quantity
	electrum_consumed.emit(quantity)
	return Error.OK
