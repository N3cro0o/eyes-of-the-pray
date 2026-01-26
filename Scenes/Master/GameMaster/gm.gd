class_name GameMaster extends Node

#region Variables

static var instance: GameMaster

@export var available_scenes: Array[PackedScene]

#endregion

func _init():
	instance = self

func _ready():
	pass

func _kill_game():
	get_tree().quit(0)

func _change_scene(id: int) -> int:
	if id >= available_scenes.size() || id < 0:
		return 1
	get_tree().change_scene_to_packed(available_scenes[id])
	return 0
