class_name StampState
extends Node

@warning_ignore("unused_signal")
signal transition_requested(from: StampState, to: State)

enum State {IMAGE, COLLECTION, FOCUSED}

@export var state: State


func enter() -> void:
	pass


func exit() -> void:
	pass
