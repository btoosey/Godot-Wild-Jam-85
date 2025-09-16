extends VBoxContainer

const CURSOR_ARROW_VERTICAL = preload("res://assets/ui/cursors/cursor_arrow_vertical.png")

@onready var top: Control = $Top
@onready var bottom: Control = $Bottom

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
	stamp_mask.position.y += 82
	stamp_mask.size.y -= 164
	is_expanded = false


func expand_stamp() -> void:
	stamp_mask.position.y -= 82
	stamp_mask.size.y += 164
	is_expanded = true


func _on_top_mouse_entered() -> void:
	Input.set_custom_mouse_cursor(CURSOR_ARROW_VERTICAL)
	is_expandable = true


func _on_top_mouse_exited() -> void:
	Input.set_custom_mouse_cursor(null)
	is_expandable = false


func _on_bottom_mouse_entered() -> void:
	Input.set_custom_mouse_cursor(CURSOR_ARROW_VERTICAL)
	is_expandable = true


func _on_bottom_mouse_exited() -> void:
	Input.set_custom_mouse_cursor(null)
	is_expandable = false
