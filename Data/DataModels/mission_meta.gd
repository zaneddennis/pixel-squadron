extends Resource
class_name MissionMeta


@export var name: String
@export var map_pos: Vector2


func _to_string() -> String:
	return "<MissionMeta:%s...>" % name
