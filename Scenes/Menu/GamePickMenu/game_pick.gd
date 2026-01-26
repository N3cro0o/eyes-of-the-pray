class_name GamePickMenu extends MainMenuSubwindow

func _start_test():
	if !GM._change_scene(1):
		print("error")
