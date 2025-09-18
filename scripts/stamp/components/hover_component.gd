class_name HoverComponent
extends Node

var is_hovered: bool = false


func _on_mouse_entered() -> void:
	is_hovered = true


func _on_mouse_exited() -> void:
	is_hovered = false
