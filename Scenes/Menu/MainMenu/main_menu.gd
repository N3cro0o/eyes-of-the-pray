class_name MainMenu extends Control

#region Variables

@onready var subwindows_tab: TabContainer = $Margin/Split/Right/Subwindows
@onready var options_subwindow: OptionsMenu = $Margin/Split/Right/Subwindows/Options
@onready var game_pick_subwindow: Control = $Margin/Split/Right/Subwindows/GamePick

#endregion

#region Buttons

func _start_game_press():
	_toggle_game_pick()
	#if !GM._change_scene(1):
		#print("error")

func _options_press():
	_toggle_options()

func _quit_game_press():
	GM._kill_game()

func _credits_press():
	_toggle_credits()

#endregion

func _toggle_options():
	_toggle_to_window_index(0)
	options_subwindow._reset_tabs()

func _toggle_credits():
	_toggle_to_window_index(1)

func _toggle_game_pick():
	_toggle_to_window_index(2)

func _toggle_to_window_index(id: int):
	if subwindows_tab.current_tab != id:
		subwindows_tab.current_tab = id
	else:
		subwindows_tab.current_tab = -1
