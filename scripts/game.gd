extends Node2D

@onready var ball = $Ball
@onready var label_pongs = $Pongs
@onready var label_tutorial = $Tutorial
@onready var positions = $Positions
@onready var backgroud = $Background

var last_position
var asteroid_scene = preload("res://scenes/asteroid.tscn")

var asteroid_textures: Array[Texture2D] = [
	preload("res://sprites/Asteroide1.png"),
	preload("res://sprites/Asteroide2.png"),
	preload("res://sprites/Asteroide3.png"),
	preload("res://sprites/Asteroide4.png"),
	preload("res://sprites/Asteroide5.png"),
	preload("res://sprites/Asteroide6.png")
]

var resource_background = {}

func _ready() -> void:
	load_resource()

func _process(_delta: float) -> void:
	label_pongs.text = str(ball.pongs)
	
	if ball.started:
		label_pongs.visible = true
		label_tutorial.visible = false
		
	change_bg_color()

func _on_hole_body_entered(_body: Node2D) -> void:
	call_deferred("reload_scene")

func reload_scene():
	get_tree().reload_current_scene()

func _on_timer_spawner_timeout() -> void:
	spawn_asteroid()
	
func spawn_asteroid():
	if (ball.started):
		var position_list = positions.get_children()
		var spawn_position = position_list.pick_random()
		
		if (spawn_position != last_position):
			var asteroid_instance = asteroid_scene.instantiate()
			
			set_color_asteroid_spawn(asteroid_instance)		
			
			asteroid_instance.global_position = spawn_position.position
			add_child(asteroid_instance)
			last_position = spawn_position
		else:
			spawn_asteroid()
			
func load_resource():
	resource_background = {
		1: preload("res://sprites/Fundo1.png"),
		2: preload("res://sprites/Fundo2.png"),
		3: preload("res://sprites/Fundo3.png"),
		4: preload("res://sprites/Fundo4.png"),
		5: preload("res://sprites/Fundo5.png"),
		6: preload("res://sprites/Fundo6.png"),
	}
	
func change_bg_color():
	var index = clamp(int(ball.pongs / 10) + 1, 1, 6)	
	backgroud.texture = resource_background[index]
	
func set_color_asteroid_spawn(asteroid_instance: Node):
	var sprite = asteroid_instance.get_child(0) as Sprite2D
	var index = clamp(int(ball.pongs / 10), 0, 5)
	sprite.texture = asteroid_textures[index]
