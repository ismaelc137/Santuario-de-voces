extends CharacterBody2D

@export var speed : float = 200  # Velocidad de movimiento
var animated_sprite : AnimatedSprite2D
var has_key = false
func _ready():
	animated_sprite = $AnimatedSprite2D  # Asegúrate de que AnimatedSprite2D esté bien referenciado

func _process(delta):
	var direction = Vector2.ZERO  # Inicia la dirección en 0

	# Detecta si se presiona alguna tecla de flecha para mover el personaje
	if Input.is_action_pressed("ui_right"):
		direction.x = 1  # Mueve a la derecha
	elif Input.is_action_pressed("ui_left"):
		direction.x = -1  # Mueve a la izquierda

	if direction != Vector2.ZERO:
		direction = direction.normalized() * speed  # Normaliza y aplica la velocidad
		velocity = direction  # Asignamos la dirección como velocidad

		# Mueve al personaje con move_and_slide (sin parámetros)
		move_and_slide()  # move_and_slide usa internamente la variable 'velocity'

		# Reproduce la animación correspondiente
		if direction.x > 0:
			animated_sprite.play("walk_r")  # Animación de caminar a la derecha
		elif direction.x < 0:
			animated_sprite.play("walk_l")  # Animación de caminar a la izquierda
	else:
		velocity = Vector2.ZERO  # Detenemos el movimiento cuando no hay dirección
		move_and_slide()  # Aseguramos que el personaje se detiene
		animated_sprite.play("indle")  # Reproduce la animación de reposo "indle" cuando no se mueve
