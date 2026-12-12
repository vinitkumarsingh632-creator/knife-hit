extends Node2D
@onready var marker = $position
@onready var knife = preload("res://knife.tscn")
var currentKnife = null

func collide (body):
	$knife_hit.play()
	currentKnife.get_node("Node2D/Area2D").area_entered.disconnect(collide)
	remove_child(currentKnife)
	$enemy.add_child(currentKnife)
	var dir: Vector2 = currentKnife.position.normalized()
	currentKnife.rotation = 5
	currentKnife.position = dir * 200
	print(dir)
	currentKnife.z_index = -1
	state = false
	
var velocity = 5
var gravity = 1
var state = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_create_knife()

func _create_knife():
	currentKnife = knife.instantiate()
	
	
	add_child(currentKnife)
	currentKnife.global_position = marker.global_position
	currentKnife.get_node("Node2D/Area2D").area_entered.connect(collide)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:

	if(state):
		print(state)
		currentKnife.position.y -= velocity
		velocity += gravity
	if(Input.is_action_just_pressed("ui_accept")):
		state = true
