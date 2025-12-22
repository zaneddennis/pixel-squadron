extends VBoxContainer
class_name ObjectivesUI


func Activate(a: Array[Objective]):
	for obj in a:
		print(obj)
		
		var l = Label.new()
		l.text = _format_objective_text(obj)
		add_child(l)


func _format_objective_text(obj: Objective) -> String:
	var text = obj.display_text
	if "$TIMER$" in text:
		pass
	
	var completed = "[ ] "
	
	return completed + text
