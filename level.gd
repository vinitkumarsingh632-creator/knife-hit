extends Control

var levels = {
	1:{
		"status":"Incomplete"
	},
	2:{
		"status":"Locked"
	},
	3:{
		"status":"Locked"
	}
}
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$"TextureRect/HBoxContainer/level1".gui_input.connect(level1_event.bind($"TextureRect/HBoxContainer/level1"))
	$"TextureRect/HBoxContainer/level2".gui_input.connect(level1_event.bind($"TextureRect/HBoxContainer/level2"))
	$"TextureRect/HBoxContainer/level3".gui_input.connect(level1_event.bind($"TextureRect/HBoxContainer/level3"))


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func level1_event(event,body):
	
	if(event is InputEventMouseButton and event.pressed):
		print('runned')
		var node = body.get_node("VBoxContainer/status").text
		print(node)
		if(node == "Locked"):
			$Label.visible = true
			$Timer.start()
		elif(node == "Incomplete"):
			pass
		elif(node == "Completed"):
			pass


func _on_timer_timeout() -> void:
	$Label.visible = false
