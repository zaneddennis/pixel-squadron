extends CanvasLayer
class_name UI


@export var player: Airplane


func _physics_process(delta: float) -> void:
	if $BoundaryWarning.visible:
		UpdateBoundaryWarning()
	
	$Speedometer.value = (player.speed - player.min_speed) / (player.max_speed - player.min_speed)


func UpdateBoundaryWarning():
	$BoundaryWarning.text = "Return to Mission Area!\n%d" % (1 + $BoundaryWarning/Timer.time_left)


func Pause():
	$Pause.Activate()
