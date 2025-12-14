extends Panel
class_name PauseMenu


func Activate():
	show()
	$VBox/Resume.grab_focus()


func _on_resume_pressed() -> void:
	hide()
	get_tree().paused = false
