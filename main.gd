extends Node2D
@onready var marker = $position
@onready var knife = preload("res://knife.tscn")
@onready var avlKnife = preload("res://Assets/Play/play_knife_blue_01.png")
@onready var emptyKnife = preload("res://Assets/Play/play_knife_white_01.png")
var knifeTexture = preload("res://Assets/Knives/item knife-1.png")

var successKnife = []
var currentKnife = null
var settingStatus = false
var knifeAvailable = []
var falling = false
var fallingSpeed = 600
var velocity = 5
var settingFlag = true
var gravity = 2
var state = false
var fill = 5

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_fill_knife(fill)
	_create_knife()
	
func knife_fall():
	falling = true
	
func _fill_knife(num):
	for i in range(num):
		var textureRect = TextureRect.new()
		textureRect.texture = avlKnife
		$knifeSlot.add_child(textureRect)
		knifeAvailable.append(textureRect)
		print('fill knife')
func collide(area: Area2D):
	print(state)
	

	if not state:
		return
	
	state = false
	if(successKnife.size() == 0):
		successKnife.append(currentKnife) 
		print('first knife hit')
	elif(successKnife.size() != 0):
		for i in successKnife:
			if(i.get_node("Node2D/Area2D") == area):
				knife_fall.call_deferred()
				
				return
	successKnife.append(currentKnife)
	$knife_hit.play()
	
	
	var hit_knife = currentKnife
	hit_knife.get_node("Node2D/Area2D").area_entered.disconnect(collide)
	
	
	_stick_knife.call_deferred(hit_knife)
func _stick_knife(hit_knife: Node2D):
	
	var local_pos = $enemy.to_local(hit_knife.global_position)
	var dir = local_pos.normalized()
	
	hit_knife.reparent($enemy)
	hit_knife.position = dir * 180
	
	hit_knife.rotation = dir.angle() - PI / 2 
	hit_knife.z_index = -1
	velocity = 5
	if knifeAvailable.size() > 0:
		_create_knife()
func _create_knife():
	velocity = 5
	currentKnife = knife.instantiate()
	currentKnife.get_node("Node2D").texture = knifeTexture
	add_child(currentKnife)
	currentKnife.global_position = marker.global_position
	currentKnife.get_node("Node2D/Area2D").area_entered.connect(collide)
	print("create knife runn")

func _off_screen ():
	print('falling')
	if(currentKnife.position.y > 1030):
		falling = false
		currentKnife.queue_free()
		if(knifeAvailable.size() > 0):
			_create_knife()
		
func _process(delta: float) -> void:

	if(state and falling != true):
		
		currentKnife.position.y -= velocity * delta * 500
		velocity += gravity * delta *10
	elif(!state and falling):
		currentKnife.position.y += fallingSpeed * delta
		_off_screen()
	if(Input.is_action_just_pressed("ui_accept") and knifeAvailable.size() > 0):
		knifeAvailable[0].texture = emptyKnife
		
		knifeAvailable.pop_front()
		state = true
		
		
		


func _on_texture_button_pressed() -> void:
	$Control.visible = true
	$buttonpressed.play()


func _on_restart_pressed() -> void:
	$buttonpressed.play()
	for i in successKnife:
		i.queue_free()
	successKnife.clear()
	for i in knifeAvailable:
		i.queue_free()
	for i in $knifeSlot.get_children():
		i.queue_free()
	knifeAvailable.clear()
	velocity = 5
	falling = false
	get_tree().reload_current_scene()
	
	
	
