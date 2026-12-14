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
var labelOn = false
var velocity = 5
var settingFlag = true
var gravity = 2
var state = false
var fill = Helper.fill

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_fill_knife(fill)
	_create_knife()
	print(Helper.fill)
	
func knife_fall():
	falling = true
	
func _fill_knife(num):
	for i in range(num):
		var textureRect = TextureRect.new()
		textureRect.texture = avlKnife
		$knifeSlot.add_child(textureRect)
		knifeAvailable.append(textureRect)
	
func collide(area: Area2D):
	
	

	if not state:
		return
	
	state = false
	if(successKnife.size() == 0):
		successKnife.append(currentKnife) 
		
	elif(successKnife.size() != 0):
		for i in successKnife:
			if(i.get_node("Node2D/Area2D") == area):
				$faah.play()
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
	

func _off_screen ():
	
	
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
	if(Input.is_action_just_pressed("ui_accept") and knifeAvailable.size() > 0 and !falling):
		knifeAvailable[0].texture = emptyKnife
		
		knifeAvailable.pop_front()
		state = true
	if(knifeAvailable.size() == 0 and labelOn == false):
		labelOn = true
		$greet.visible = true
		$greet.modulate.a = 1
		$greet.z_index = 100
		AudioStreamPlayerGlobal.status = false
		Victory.status = true
		
		


func _on_texture_button_pressed() -> void:
	$Control.visible = true
	$buttonpressed.play()
	if(labelOn):
		$greet.visible = false
		Victory.status = false
		AudioStreamPlayerGlobal.status = true
		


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
	if(labelOn):
		$greet.visible = false
		$greet.z_index = -1
		Victory.status = false
		AudioStreamPlayerGlobal.status = true
		labelOn  = false
	
	
	
