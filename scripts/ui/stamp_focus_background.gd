extends Panel

@onready var game_state_machine: GameStateMachine = $"../GameStateMachine" as GameStateMachine


var is_hovered: bool = false


func _on_mouse_entered() -> void:
	is_hovered = true


func _on_mouse_exited() -> void:
	is_hovered = false


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("stamp_focus_background_clicked"):
		if !is_hovered:
			return

		is_hovered = false
		game_state_machine._on_transition_requested(game_state_machine.current_state, GameState.State.COLLECTION)
