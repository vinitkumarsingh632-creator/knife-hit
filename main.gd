extends Node2D
@onready var marker = $position
@onready var knife = preload("res://knife.tscn")
@onready var avlKnife = preload("res://Assets/Play/play_knife_blue_01.png")
@onready var emptyKnife = preload("res://Assets/Play/play_knife_white_01.png")
@onready var knifeTexture = preload("res://Assets/Knives/item knife-01.png")
var currentKnife = null
var knifeAvailable = []
#func collide (body):
	#$knife_hit.play()
	#currentKnife.get_node("Node2D/Area2D").area_entered.disconnect(collide)
	#remove_child(currentKnife)
	#$enemy.add_child(currentKnife)
	#var dir: Vector2 = currentKnife.position.normalized()
	#currentKnife.rotation = 5
	#currentKnife.position = dir * 180
	#
	#currentKnife.z_index = -1
	#state = false
	#if(knifeAvailable.size() > 0):
		#_create_knife()
	
var velocity = 10
var gravity = 2
var state = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_fill_knife(6)
	_create_knife()
func _fill_knife(num):
	for i in range(num):
		var textureRect = TextureRect.new()
		textureRect.texture = avlKnife
		$knifeSlot.add_child(textureRect)
		knifeAvailable.append(textureRect)
func collide(area: Area2D):
	
	# Ignore collisions if the knife isn't currently flying
	if not state:
		return
	
	state = false
	$knife_hit.play()
	
	var hit_knife = currentKnife
	hit_knife.get_node("Node2D/Area2D").area_entered.disconnect(collide)
	
	# Defer reparenting so Godot isn't locked mid-physics step
	_stick_knife.call_deferred(hit_knife)
func _stick_knife(hit_knife: Node2D):
	# Convert knife position into $enemy's local space before reparenting
	var local_pos = $enemy.to_local(hit_knife.global_position)
	var dir = local_pos.normalized()
	
	hit_knife.reparent($enemy)
	hit_knife.position = dir * 180
	# Point the knife toward the center of the log
	hit_knife.rotation = dir.angle() - PI / 2 
	hit_knife.z_index = -1
	velocity = 10
	if knifeAvailable.size() > 0:
		_create_knife()
func _create_knife():
	currentKnife = knife.instantiate()
	
	add_child(currentKnife)
	currentKnife.global_position = marker.global_position
	currentKnife.get_node("Node2D/Area2D").area_entered.connect(collide)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:

	if(state):
		print(delta)
		currentKnife.position.y -= velocity * delta * 500
		velocity += gravity * delta *10
	if(Input.is_action_just_pressed("ui_accept") and knifeAvailable.size() > 0):
		knifeAvailable[0].texture = emptyKnife
		knifeAvailable.pop_front()
		state = true
		
