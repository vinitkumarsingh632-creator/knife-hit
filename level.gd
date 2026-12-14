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
	$"TextureRect/HBoxContainer/level1".gui_input.connect(_on_level_1_gui_input.bind($"TextureRect/HBoxContainer/level1"))


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_level_1_gui_input(event,body):
	
	if(event is InputEventMouseButton and event.pressed):
		print('runned')
		var node = body.get_node("VBoxContainer/status").text
		print(node)
		if(node == "Locked"):
			$Label.visible = true
			$Timer.start()
			


func _on_timer_timeout() -> void:
	$Label.visible = false
