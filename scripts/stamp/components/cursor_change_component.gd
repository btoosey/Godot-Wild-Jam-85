extends Node

const CURSOR_ARROW_HORIZONTAL = preload("uid://6qne8ncqi221")
const CURSOR_ARROW_VERTICAL = preload("uid://bcve5gy2akvwx")

@export var vertical_growth: VerticalGrowthBars
@export var horizontal_growth: HorizontalGrowthBars


func update_cursor() -> void:
	if vertical_growth.is_expandable && !horizontal_growth.is_expandable:
		Input.set_custom_mouse_cursor(CURSOR_ARROW_VERTICAL)
	elif horizontal_growth.is_expandable && !vertical_growth.is_expandable:
		Input.set_custom_mouse_cursor(CURSOR_ARROW_HORIZONTAL)
	else:
		Input.set_custom_mouse_cursor(null)
