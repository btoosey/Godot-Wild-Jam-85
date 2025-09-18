class_name FocusComponent
extends Control

signal stamp_focused

@export var hover_component: HoverComponent

@onready var stamp_state_machine: StampStateMachine = $"../StampStateMachine"

var is_enabled: bool = false
var is_focused: bool = false


func _input(event: InputEvent) -> void:
	if !is_enabled:
		return
	#TODO Add conditional here to see if stamp has already been collected or not
	if event.is_action_pressed("select_stamp"):
		if hover_component.is_hovered:
			is_focused = true
			stamp_focused.emit()
			hover_component.mouse_filter = Control.MOUSE_FILTER_IGNORE
			stamp_state_machine._on_transition_requested(stamp_state_machine.current_state, StampState.State.FOCUSED)
