extends Pilot
class_name PlayerPilot


signal pause


func _physics_process(_delta: float) -> void:
	HandleInput()


func HandleInput():
	
	if Input.is_action_pressed("throttle_up"):
		throttle.emit(1)
	elif Input.is_action_pressed("throttle_down"):
		throttle.emit(-1)
	else:
		throttle.emit(0)
	
	if Input.is_action_pressed("turn_left"):
		var v = -1 * Input.get_action_strength("turn_left")
		turn.emit(v)
	elif Input.is_action_pressed("turn_right"):
		var v = Input.get_action_strength("turn_right")
		turn.emit(v)
	else:
		turn.emit(0)
	
	if Input.is_action_pressed("aim_strafe"):
		aim.emit(1)
	else:
		aim.emit(0)
	
	if Input.is_action_pressed("fire_weapon"):
		firing.emit(1)
	else:
		firing.emit(0)
	
	if Input.is_action_just_pressed("pause"):
		pause.emit()
