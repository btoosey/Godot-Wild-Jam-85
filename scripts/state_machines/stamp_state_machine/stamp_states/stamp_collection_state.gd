extends StampState

@onready var focus_component: FocusComponent = $"../../FocusComponent"


func enter() -> void:
	focus_component.is_enabled = true


func exit() -> void:
	focus_component.is_enabled = false
