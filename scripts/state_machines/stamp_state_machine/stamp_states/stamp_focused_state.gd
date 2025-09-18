extends StampState

@onready var horizontal_growth: HorizontalGrowthBars = $"../../StampMask/HorizontalGrowth"
@onready var vertical_growth: VerticalGrowthBars = $"../../StampMask/VerticalGrowth"


func enter() -> void:
	horizontal_growth.is_enabled = true
	vertical_growth.is_enabled = true


func exit() -> void:
	if horizontal_growth.is_expanded:
		horizontal_growth.contract_stamp()

	if vertical_growth.is_expanded:
		vertical_growth.contract_stamp()

	horizontal_growth.is_enabled = false
	vertical_growth.is_enabled = false
