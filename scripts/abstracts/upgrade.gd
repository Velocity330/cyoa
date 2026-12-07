class_name Upgrade
extends Node

signal leveled_up

var level : int = -1

var title : String = "Title not defined."

var base_cost : int = -1

var cost : int = -1

func description() -> String:
	return "Description not defined."

func calculate_cost() -> void:
	printerr("calculate_cost() method not defined.")

func can_afford() -> bool:
	return false

func level_up() -> void:
	printerr("level_up() method not defined.")
