extends CharacterBody2D

@export var speed = 100
var ball

# É executado uma única vez e o mais rapido possivel assim que o nó esta pronto
func _ready() -> void:
	ball = get_parent().get_node("Ball")

# É executado a cada frame do jogo, é um game-loop que sempre executa
# utilizado para atualizar algo do jogo, pontos de vida etc
func _process(_delta: float) -> void:
	# Verificar quando o jogador aperta o botão de tiro para disparar
	pass
	
# É bem parecido com o metodo _process porem é mais utilizado para atualização fisica dos quadros
func _physics_process(delta: float) -> void:
	# Derrubamos a nave inimiga quando o tiro é atingido
	
	velocity.x = 0
	
	if ball.started:
		if Input.is_action_pressed("ui_left"):
			velocity.x -= speed
		if Input.is_action_pressed("ui_right"):
			velocity.x += speed
	
		move_and_collide(velocity * delta)	
	
