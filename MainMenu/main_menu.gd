extends CanvasLayer
class_name MainMenu


signal mission_selected(i: int)


func _ready() -> void:
	$VBox/HBox/Buttons/Play.grab_focus()


func _on_exit_pressed() -> void:
	get_tree().quit()


func _on_play_pressed() -> void:
	$VBox/HBox/Content/MissionSelect.Activate()


func _on_mission_select_mission_selected(i: int) -> void:
	mission_selected.emit(i)
