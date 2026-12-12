extends Node2D
func collide (body):
	$"knife/Node2D/Area2D".area_entered.disconnect(collide)
	var child = $knife
	remove_child(child)
	$enemy.add_child(child)
	
	state = false
var velocity = 5
var gravity = 1
var state = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$"knife/Node2D/Area2D".area_entered.connect(collide)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if(state):
		$knife.position.y -= velocity
		velocity += gravity
	if(Input.is_action_just_pressed("ui_accept")):
		state = true
