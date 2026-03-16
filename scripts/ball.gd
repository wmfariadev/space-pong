extends CharacterBody2D

var started = false
var start_speed = 500
var incremental_speed = 1.02
var angle = [-250, 250]
var pongs = 0
var timer_spawner
var max_speed = 1500

func _ready() -> void:
	timer_spawner = get_parent().get_node("TimerSpawner")

func _physics_process(delta: float) -> void:
	if Input.is_action_pressed("StartBall") and !started:
		start_game()
	
	if started:
		var collision = move_and_collide(velocity * delta)
		
		if collision != null:
			if collision.get_collider().name == "TopWall":				
				if (velocity.length() <= max_speed):					
					velocity = velocity.bounce(collision.get_normal()) * incremental_speed
				pongs += 1
			else:
				velocity = velocity.bounce(collision.get_normal())
	
		
func start_game():
	timer_spawner.start()
	started = true
	velocity.y = -start_speed
	velocity.x = angle.pick_random()
	timer_spawner.start()
