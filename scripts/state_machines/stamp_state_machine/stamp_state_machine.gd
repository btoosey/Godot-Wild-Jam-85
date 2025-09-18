class_name StampStateMachine
extends Node

@export var initial_state: StampState

var current_state: StampState
var states := {}


func init() -> void:
	for child in get_children():
		if child is StampState:
			states[child.state] = child
			child.transition_requested.connect(_on_transition_requested)

	if initial_state:
		initial_state.enter()
		current_state = initial_state


func on_input(event: InputEvent) -> void:
	if current_state:
		current_state.on_input(event)


func _on_transition_requested(from: StampState, to: StampState.State) -> void:
	if from != current_state:
		return

	var new_state: StampState = states[to]
	if not new_state:
		return

	if current_state:
		current_state.exit()

	new_state.enter()
	current_state = new_state
