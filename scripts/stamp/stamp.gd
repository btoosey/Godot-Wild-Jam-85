extends Control

@export var hover_component: HoverComponent

@onready var stamp_mask: Control = $StampMask
@onready var horizontal_growth: HorizontalGrowthBars = $StampMask/HorizontalGrowth
@onready var vertical_growth: VerticalGrowthBars = $StampMask/VerticalGrowth
@onready var cursor_change_component: Node = $StampMask/CursorChangeComponent


func _ready() -> void:
	horizontal_growth.update_cursor.connect(_on_update_cursor)
	vertical_growth.update_cursor.connect(_on_update_cursor)


func _on_update_cursor() -> void:
	cursor_change_component.update_cursor()
