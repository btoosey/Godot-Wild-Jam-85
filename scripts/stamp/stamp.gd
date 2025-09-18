class_name Stamp
extends Control

@export var focus_component: FocusComponent

@onready var stamp_state_machine: StampStateMachine = $StampStateMachine as StampStateMachine
@onready var game_state_machine: GameStateMachine = $"../../GameStateMachine" as GameStateMachine
@onready var stamp_mask: Control = $StampMask
@onready var horizontal_growth: HorizontalGrowthBars = $StampMask/HorizontalGrowth
@onready var vertical_growth: VerticalGrowthBars = $StampMask/VerticalGrowth
@onready var cursor_change_component: Node = $StampMask/CursorChangeComponent
@onready var hover_component: HoverComponent = $StampMask/HoverComponent


func _ready() -> void:
	stamp_state_machine.init()
	focus_component.stamp_focused.connect(_on_stamp_focused)
	horizontal_growth.update_cursor.connect(_on_update_cursor)
	vertical_growth.update_cursor.connect(_on_update_cursor)


func _on_stamp_focused() -> void:
	horizontal_growth.is_enabled = true
	vertical_growth.is_enabled = true
	game_state_machine._on_transition_requested(game_state_machine.current_state, GameState.State.STAMP_FOCUS)


func _on_update_cursor() -> void:
	cursor_change_component.update_cursor()
