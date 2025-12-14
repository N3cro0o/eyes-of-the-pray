class_name GameMaster extends Node

static var instance: GameMaster

func _init():
	instance = self

func _ready():
	pass

func _kill_game():
	get_tree().quit(0)
