class_name Game
extends Node

static var ref : Game

func _singleton_check() -> void:
	if not ref:
		ref = self
		return
	
	queue_free()

@export var scene_user_interface : PackedScene

var data : Data

func _enter_tree() -> void:
	_singleton_check()
	data = Data.new()
	SaveSystem.load_data()

func _ready() -> void:
	var node_user_interface : UserInterface = scene_user_interface.instantiate() as UserInterface
	add_child(node_user_interface)

func _on_save_timer_timeout() -> void:
	SaveSystem.save_data()
