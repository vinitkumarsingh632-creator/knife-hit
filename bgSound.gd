extends AudioStreamPlayer

var status = true
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	play()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if(status == false and  playing):
		stop()
	elif(status == true and not playing):
		play()
