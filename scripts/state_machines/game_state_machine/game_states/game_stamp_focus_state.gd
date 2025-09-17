extends GameState

@onready var stamp_focus_background: Panel = $"../../StampFocusBackground"


func enter() -> void:
	stamp_focus_background.visible = true


func exit() -> void:
	stamp_focus_background.visible = false
	var stamps = get_tree().get_nodes_in_group("stamps")
	for stamp: Stamp in stamps:

		stamp.horizontal_growth.is_enabled = false
		stamp.horizontal_growth.is_expandable = false
		stamp.vertical_growth.is_enabled = false
		stamp.vertical_growth.is_expandable = false
		stamp.focus_component.is_focused = false
		stamp.hover_component.mouse_filter = Control.MOUSE_FILTER_STOP
