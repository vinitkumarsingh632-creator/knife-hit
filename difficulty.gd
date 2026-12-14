extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	visible = false
	



func _on_option_button_item_selected(index: int) -> void:
	Helper.rotating_body = int( $"rotation_speed/OptionButton".get_item_text(index))
	
	
	


func knife_count(index: int) -> void:
	
	Helper.fill = int($"Knifes/OptionButton".get_item_text(index))
	if(get_node_or_null("/root/Node2D") != null):
		$/root/Node2D/restart.pressed.emit()
	
