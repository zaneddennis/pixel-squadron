extends CharacterBody2D
class_name Unit


@export var max_hp: int = 0
@onready var hp: int = max_hp

var weapons


func _ready() -> void:
	$HealthBar.max_value = max_hp


func _physics_process(delta: float) -> void:
	$HealthBar.value = hp
	if hp == max_hp:
		$HealthBar.hide()
	else:
		$HealthBar.show()


func HitByProjectile(p: Projectile):
	$HitSFX.play()
	hp -= p.damage
	if hp <= 0:
		Die()


func Die():
	queue_free()
