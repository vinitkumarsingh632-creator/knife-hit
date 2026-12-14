extends HBoxContainer


func _ready() -> void:
	pass # Replace with function body.


func _process(delta: float) -> void:
	pass

#func _on_speaker_pressed() -> void:
	#if(AudioStreamPlayerGlobal.status):
		#AudioStreamPlayerGlobal.status = false
		#$speaker.texture_normal = load("res://Assets/Setting/setting_button_off.png")
	#elif(!AudioStreamPlayerGlobal.status):
		#AudioStreamPlayerGlobal.status = true
		#$speaker.texture_normal = load("res://Assets/Setting/setting_button_on.png")
