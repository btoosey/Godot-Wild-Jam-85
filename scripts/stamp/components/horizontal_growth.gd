extends HBoxContainer

const CURSOR_ARROW_HORIZONTAL = preload("res://assets/ui/cursors/cursor_arrow_horizontal.png")

@onready var left: Control = $Left
@onready var right: Control = $Right

var stamp_mask
var is_expandable: bool = false
var is_expanded: bool = false


func _ready() -> void:
	stamp_mask = get_parent()


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("toggle_expansion"):
		if !is_expandable:
			return

		toggle_expansion()


func toggle_expansion() -> void:
	if is_expanded:
		contract_stamp()
	else:
		expand_stamp()


func contract_stamp() -> void:
	stamp_mask.position.x += 69
	stamp_mask.size.x -= 138
	is_expanded = false


func expand_stamp() -> void:
	stamp_mask.position.x -= 69
	stamp_mask.size.x += 138
	is_expanded = true


func _on_left_mouse_entered() -> void:
	Input.set_custom_mouse_cursor(CURSOR_ARROW_HORIZONTAL)
	is_expandable = true


func _on_left_mouse_exited() -> void:
	Input.set_custom_mouse_cursor(null)
	is_expandable = false


func _on_right_mouse_entered() -> void:
	Input.set_custom_mouse_cursor(CURSOR_ARROW_HORIZONTAL)
	is_expandable = true


func _on_right_mouse_exited() -> void:
	Input.set_custom_mouse_cursor(null)
	is_expandable = false
