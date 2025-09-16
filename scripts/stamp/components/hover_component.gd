class_name HoverComponent
extends Node

var is_enabled: bool = true

var is_hovered: bool = false


func _on_mouse_entered() -> void:
	if !is_enabled:
		return

	is_hovered = true


func _on_mouse_exited() -> void:
	is_hovered = false
