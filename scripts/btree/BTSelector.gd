class_name BTSelector
extends BTNode

var children: Array[BTNode]

func tick(agent) -> int:
	for child in children:
		var status = child.tick(agent)
		if status != state.FAILURE:
			return status
	return state.FAILURE
