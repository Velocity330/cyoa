class_name Clicker
extends View

func _ready() -> void:
	super()
	visible = false

func create_mana() -> void:
	HandlerMana.ref.trigger_clicker()

func _on_button_pressed() -> void:
	create_mana()
