extends Unit
class_name Airplane


# inputs
@export var pilot: Pilot
var throttle: int = 0  # {-1, 0, 1}
var turning: float = 0.0  # [-1.0, 1.0]
var firing: int = 0  # {0, 1}
var aiming_at: int = 0  # 0 == air, 1 == strafe, 2 == special


# attributes
var acceleration: float = 64.0
var turn_speed: float = TAU/4

var max_speed = 128.0
var min_speed = 64.0


# status
var speed: float = 64.0  # px/s

@onready var crosshair_air: Sprite2D = get_node_or_null("CrosshairAir")
@onready var crosshair_strafe: Sprite2D = get_node_or_null("CrosshairStrafe")

@export var guns: Array[ForwardGun]


func _ready() -> void:
	super()
	
	if pilot:
		pilot.throttle.connect(_on_pilot_throttle)
		pilot.turn.connect(_on_pilot_turn)
		pilot.aim.connect(_on_pilot_aim)
		pilot.firing.connect(_on_pilot_fire)
	
	$PropellerSFX.play()


func _physics_process(delta: float) -> void:
	super(delta)
	
	speed += float(throttle) * acceleration * delta
	speed = clamp(speed, min_speed, max_speed)
	
	rotation += turning * turn_speed * delta
	
	var dir = Vector2.from_angle(rotation - (TAU/4))
	velocity = dir * speed
	move_and_slide()
	
	if firing:
		for g: ForwardGun in guns:
			g.Fire(aiming_at)
	else:
		for g: ForwardGun in guns:
			g.StopFire()


func _on_pilot_throttle(value):
	throttle = value

func _on_pilot_turn(value):
	turning = value

func _on_pilot_aim(value):
	aiming_at = value
	
	if aiming_at == 0:
		crosshair_air.show()
		crosshair_strafe.hide()
	elif aiming_at == 1:
		crosshair_air.hide()
		crosshair_strafe.show()
	else:
		assert(false)

func _on_pilot_fire(value):
	firing = value
