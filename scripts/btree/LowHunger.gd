class_name LowHunger
extends BTNode

func tick(agent) -> int:
	if agent.hunger <= 0.5:
		return state.SUCCESS
	else:
		return state.FAILURE
