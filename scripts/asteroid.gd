extends Area2D

@export var speed = 140
@export var rotation_speed = 1.3
@onready var timer_delete = $TimerDelete
@onready var audio_explosion = $AudioStreamPlayer2D

var start_side

func _ready() -> void:
	start_side = "right" if global_position.x > 0 else "left"
	
func _process(delta: float) -> void:
	if (start_side == "right"):
		global_position.x -= speed * delta
		rotation -= rotation_speed * delta
	elif (start_side == "left"):
		global_position.x += speed * delta
		rotation += rotation_speed * delta


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	timer_delete.start()


func _on_timer_delete_timeout() -> void:
	queue_free()


func _on_body_entered(body: Node2D) -> void:
	body.pongs += 1
	queue_free() 
