extends Panel
class_name MissionSelect


signal mission_selected(i: int)


@export var MISSION_BUTTON: PackedScene


@export var mission_metas: Array[MissionMeta]


func _ready() -> void:
	
	var i = 1
	for mm: MissionMeta in mission_metas:
		var b: Button = MISSION_BUTTON.instantiate()
		$Background.add_child(b)
		b.text = str(i)
		b.position = mm.map_pos
		
		b.pressed.connect(_on_mission_button_pressed.bind(i))
		
		i += 1


#func Toggle():
#	visible = !visible
func Activate():
	show()
	$Background.get_child(0).grab_focus()


func _on_mission_button_pressed(i: int):
	mission_selected.emit(i)
