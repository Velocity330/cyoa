class_name LabelMana
extends Label

func _ready() -> void:
	update_text()
	HandlerMana.ref.mana_created.connect(update_text)
	HandlerMana.ref.mana_consumed.connect(update_text)

func update_text(_quantity : int = -1) -> void:
	text = "Mana: %s" %Game.ref.data.mana
