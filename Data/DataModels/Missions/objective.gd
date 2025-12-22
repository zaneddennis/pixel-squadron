extends Resource
class_name Objective


enum OUTCOME{WIN, LOSE}
@export var outcome: OUTCOME

@export var display_text: String


func _to_string() -> String:
	return "<Objective>"
