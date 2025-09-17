class_name FocusComponent
extends Control

signal stamp_focused

@export var hover_component: HoverComponent

var is_focused: bool = false


func _input(event: InputEvent) -> void:
	#TODO Add conditional here to see if stamp has already been collected or not
	if event.is_action_pressed("select_stamp"):
		if hover_component.is_enabled && hover_component.is_hovered:
			is_focused = true
			stamp_focused.emit()
			hover_component.mouse_filter = Control.MOUSE_FILTER_IGNORE
