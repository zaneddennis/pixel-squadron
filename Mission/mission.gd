extends Node2D
class_name Mission


signal mission_complete


@export var objectives: Array[Objective]


var player_outside_boundary: bool = false


func _ready() -> void:
	$Units/Air/Player.get_node("PlayerPilot").pause.connect(_on_pause)
	
	$UI/Objectives.Activate(objectives)


func _on_boundaries_body_exited(body: Node2D) -> void:
	if body.name == "Player" and not player_outside_boundary:
		player_outside_boundary = true
		$UI/BoundaryWarning.show()
		$UI/BoundaryWarning/Timer.start()


func _on_boundaries_body_entered(body: Node2D) -> void:
	if player_outside_boundary and body.name == "Player":
		player_outside_boundary = false
		$UI/BoundaryWarning.hide()
		$UI/BoundaryWarning/Timer.stop()


# boundary warning timer
func _on_timer_timeout() -> void:
	mission_complete.emit()


func _on_pause():
	get_tree().paused = true
	$UI.Pause()
