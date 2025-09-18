class_name HorizontalGrowthBars
extends HBoxContainer

signal update_cursor

@onready var left: Control = $Left
@onready var right: Control = $Right

var stamp_mask
var is_enabled: bool = false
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
	if !is_enabled:
		return
	is_expandable = true
	update_cursor.emit()


func _on_left_mouse_exited() -> void:
	if !is_enabled:
		return
	is_expandable = false
	update_cursor.emit()


func _on_right_mouse_entered() -> void:
	if !is_enabled:
		return
	is_expandable = true
	update_cursor.emit()


func _on_right_mouse_exited() -> void:
	if !is_enabled:
		return
	is_expandable = false
	update_cursor.emit()
