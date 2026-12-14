extends Control

var currentKnife;
@onready var knifeTexture = preload("res://Assets/Knives/item knife-1.png")
@onready var mainScene = preload("res://main.tscn")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	currentKnife = TextureRect.new()
	currentKnife.texture = knifeTexture
	add_child(currentKnife)
	currentKnife.global_position = $position.global_position;


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_setting_pressed() -> void:
	$Control.visible = true
	
	


func _on_play_pressed() -> void:
	$buttonpressed.play()
	var scene = mainScene.instantiate()
	scene.knifeTexture = currentKnife.texture
	print(currentKnife.texture)
	get_tree().change_scene_to_node(scene)
