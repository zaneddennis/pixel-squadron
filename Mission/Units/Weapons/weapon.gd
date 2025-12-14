extends Node2D
class_name Weapon


const STRAFE_RANGE = 128.0


@export var display_name: String
@export var fire_rate: float  # Hz
@export var projectile_speed: float  # px/s
@export var max_range: float  # px

@export var PROJECTILE: PackedScene

var projectile_spawner: Node
var muzzle: Node2D

var firing: bool = false
var aiming_at: int = 0


func _ready() -> void:
	var n = get_tree().root.get_node_or_null("SceneManager/Mission/Projectiles")
	var n_direct = get_tree().root.get_node_or_null("Mission/Projectiles")
	if n:
		projectile_spawner = n
	elif n_direct:
		projectile_spawner = n_direct
	
	muzzle = $Muzzle
	
	$Cooldown.wait_time = 1.0 / fire_rate


func Fire(a: int):
	aiming_at = a
	
	if not firing:
		ShootOnce()
		$Cooldown.start()
		firing = true

func StopFire():
	firing = false


# TODO: move most of this to projectile.gd or child classes
func ShootOnce():
	var p: Projectile = PROJECTILE.instantiate()
	projectile_spawner.add_child(p)
	p.global_position = muzzle.global_position
	
	p.rotation = global_rotation
	var dir = Vector2.from_angle(global_rotation - (TAU/4))
	p.velocity = dir * projectile_speed
	
	if aiming_at == 0:  # sky
		p.max_range = max_range
		p.set_collision_layer_value(2, true)
		p.set_collision_mask_value(2, true)
	elif aiming_at == 1:
		p.max_range = STRAFE_RANGE
		p.set_collision_layer_value(1, true)
		p.set_collision_mask_value(1, true)
	
	$GunSFX.play(1.35)


func _on_cooldown_timeout() -> void:
	if firing:
		ShootOnce()
