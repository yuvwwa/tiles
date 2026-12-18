class_name IsClose
extends BTNode

@export var detection_range: float = 200.0

func tick(agent) -> int:
	if not agent.player:
		return state.FAILURE
	if agent.global_position.distance_to(agent.player.global_position) <= detection_range:
		return state.SUCCESS
	else:
		return state.FAILURE
