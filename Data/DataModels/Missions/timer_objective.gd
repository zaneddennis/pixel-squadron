extends Objective
class_name TimerObjective


@export var minutes: int = 1


func _to_string() -> String:
	return "<TimerObjective:%s:%dm>" % [
		OUTCOME.keys()[outcome], 
		minutes
	]
