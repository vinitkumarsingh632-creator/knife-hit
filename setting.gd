extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if(AudioStreamPlayerGlobal.status):
		$HBoxContainer/speaker.texture_normal = load("res://Assets/Setting/setting_button_on.png")
	elif(!AudioStreamPlayerGlobal.status):
		$HBoxContainer/speaker.texture_normal = load("res://Assets/Setting/setting_button_off.png")
		


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
		


func _on_knife_pressed() -> void:
	$buttonpressed.play()
	$"Knife".visible = true


func _on_back_pressed() -> void:
	visible = false 
	$buttonpressed.play()


func _on_speaker_pressed() -> void:
	if(AudioStreamPlayerGlobal.status):
		print("on")
		AudioStreamPlayerGlobal.status = false
		$HBoxContainer/speaker.texture_normal = load("res://Assets/Setting/setting_button_off.png")
	elif(!AudioStreamPlayerGlobal.status):
		print("off")
		AudioStreamPlayerGlobal.status = true
		$HBoxContainer/speaker.texture_normal = load("res://Assets/Setting/setting_button_on.png")


func _on_difficulty_pressed() -> void:
	$Difficulty.visible = true
