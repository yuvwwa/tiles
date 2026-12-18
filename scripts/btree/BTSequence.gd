class_name BTSequence
extends BTNode

var children: Array[BTNode]

func tick(agent) -> int:
	for child in children:
		var status = child.tick(agent)
		if status != state.SUCCESS:
			return status
	return state.SUCCESS
