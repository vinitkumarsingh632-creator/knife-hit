extends Control
@onready var marker = $ColorRect/knifeSelector/knifePosition
@onready var left = $ColorRect/knifeSelector/left
@onready var right  = $ColorRect/knifeSelector/right
var currentKnife = 1
var knifes = [preload("res://Assets/Knives/item knife-1.png"),preload("res://Assets/Knives/item knife-2.png"),preload("res://Assets/Knives/item knife-3.png")]
var knifeNode ;
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	left.modulate.a = 0
	knifeNode = TextureRect.new()
	knifeNode.texture = knifes[currentKnife-1]
	
	add_child(knifeNode)
	knifeNode.global_position = marker.global_position


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_left_pressed() -> void:
	$buttonpressed.play()
	if currentKnife == 1:
		return
	currentKnife-=1
	if(currentKnife <= 19) :
		right.modulate.a = 1
		right.disabled = false
	knifeNode.texture = knifes[currentKnife - 1]
	if currentKnife > 1:
		left.modulate.a = 1
	elif currentKnife ==1:
		left.modulate.a = 0
		
		


func _on_right_pressed() -> void:
	$buttonpressed.play()
	currentKnife += 1
	if(currentKnife > 19):
		right.modulate.a = 0
		right.disabled = true
	
	if knifes.size() >= currentKnife:
		knifeNode.texture = knifes[currentKnife - 1]
	else:
		var memoryKnife = load("res://Assets/Knives/item knife-"+str(currentKnife)+".png")
		knifeNode.texture = memoryKnife
		knifes.append(memoryKnife)
	if currentKnife > 1:
		left.modulate.a = 1
	elif currentKnife ==1:
		left.modulate.a = 0
	

	

func _on_select_pressed() -> void:
	$buttonpressed.play()
	$"ColorRect/popup".visible = true
	$ColorRect/timer.wait_time = 1
	$ColorRect/timer.start()
	if(get_node_or_null("/root/home") != null):

		$"/root/home".currentKnife.texture = knifes[currentKnife - 1]
	if(get_node_or_null("/root/Node2D") != null):
		
		get_node_or_null("/root/Node2D").knifeTexture = knifes[currentKnife - 1]
		if(get_node_or_null("/root/Node2D").currentKnife.get_node_or_null("Node2D") != null):
			get_node_or_null("/root/Node2D").currentKnife.get_node_or_null("Node2D").texture = knifes[currentKnife - 1]
		


func _on_back_pressed() -> void:
	$buttonpressed.play()
	visible = false


func _on_timer_timeout() -> void:
	$"ColorRect/popup".visible = false
