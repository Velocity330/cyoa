class_name LabelElectrum
extends Label

func _ready() -> void:
	update_text()
	HandlerElectrum.ref.electrum_created.connect(update_text)
	HandlerElectrum.ref.electrum_consumed.connect(update_text)

func update_text(_quantity : int = -1) -> void:
	text = "Electrum: %s" %HandlerElectrum.ref.electrum()
