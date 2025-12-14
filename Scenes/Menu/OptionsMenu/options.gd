class_name OptionsMenu extends MainMenuSubwindow

@onready var option_tabs: TabContainer = $LayoutMargin/Layout/Options/ContentMargin/Scroll/OptionTabs

func _ready():
	option_tabs.current_tab = -1

#region Buttons

func _toggle_screen_window():
	_toggle_to_window_index(0)

func _toggle_graphics_window():
	_toggle_to_window_index(1)

func _toggle_audio_window():
	_toggle_to_window_index(2)

func _toggle_to_window_index(id: int):
	if option_tabs.current_tab == id:
		option_tabs.current_tab = -1
	else:
		option_tabs.current_tab = id

func _reset_tabs():
	option_tabs.current_tab = -1

#endregion

#region Screen

func _get_fullscreen() -> bool:
	return DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_FULLSCREEN

func _toggle_fullscreen():
	if _get_fullscreen():
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)

#endregion

#region Audio

#endregion

#region Graphics

#endregion

#region Empty
#endregion
