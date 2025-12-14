extends CharacterBody2D
class_name Projectile


var max_range: float
var traveled: float = 0.0

var damage: int = 1


func _physics_process(_delta: float) -> void:
	move_and_slide()
	
	var lsc = get_last_slide_collision()
	if lsc and lsc.get_collider() is Unit:
		#$HitSFX.play()
		
		var unit: Unit = lsc.get_collider()
		unit.HitByProjectile(self)
		queue_free()
	
	traveled += velocity.length() * _delta
	if traveled >= max_range:
		queue_free()
