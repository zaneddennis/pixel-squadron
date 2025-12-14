extends Node
class_name SceneManager


@export var MAIN_MENU: PackedScene


func _ready() -> void:
	#OpenScene(MAIN_MENU)
	OpenMainMenu()


func CloseCurrentScene():
	for n: Node in get_children():
		n.queue_free()


func OpenScene(ps: PackedScene) -> Node:
	var scene = ps.instantiate()
	add_child(scene)
	return scene


func OpenMainMenu():
	CloseCurrentScene()
	var mm: MainMenu = OpenScene(MAIN_MENU)
	mm.mission_selected.connect(_on_mm_mission_selected)

func OpenMission(i: int):
	CloseCurrentScene()
	var mission: Mission = OpenScene(
		load(
			"res://Mission/Missions/mission_%d.tscn" % i
		)
	)
	mission.mission_complete.connect(_on_mission_complete)


func _on_mm_mission_selected(i: int):
	OpenMission(i)

func _on_mission_complete():
	OpenMainMenu()
