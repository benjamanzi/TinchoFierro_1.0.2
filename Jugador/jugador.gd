extends CharacterBody2D

const SPEED = 600
const JUMP_VELOCITY = -1200
var inventory = {}
enum {IDLE, WALK, JUMP, ATTACK, DEAD, HURT}
var estado = IDLE
var ultima_direccion = 1

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D	

func _ready():
	animated_sprite_2d.animation_finished.connect(_on_anim_finished)

func _on_anim_finished():
	#if estado == DEAD:
		#animated_sprite_2d.stop()  
	if estado == ATTACK:
		estado = IDLE

func _physics_process(delta: float) -> void: 
	if estado == DEAD:
		velocity = Vector2.ZERO
		move_and_slide()
		animar()
		return
	
	if not is_on_floor():
		velocity += get_gravity() * delta 
	
	if Input.is_action_just_pressed("salto") && is_on_floor():
		velocity.y = JUMP_VELOCITY
	
	if Input.is_action_just_pressed("ui_accept") && is_on_floor():
		velocity.y = JUMP_VELOCITY
	
	if Input.is_action_just_pressed("atacar") and (estado == IDLE or estado == WALK):
		estado = ATTACK
		animated_sprite_2d.play("Attack")
		return  # evitamos que sobrescriba el estado mientras atacamos
	if estado != ATTACK:
		var direction = Input.get_axis("ui_left", "ui_right")
		if direction:
			ultima_direccion = direction
			velocity.x = direction * SPEED
			if is_on_floor():
				estado = WALK
			else:
				estado = JUMP
		else: 
			velocity.x = move_toward(velocity.x, 0, SPEED)
			if is_on_floor():
				estado = IDLE
			else:
				estado = JUMP

	move_and_slide()
	animar()
	print("Estado: ", estado)

func animar():
	if estado == IDLE:
		animated_sprite_2d.play("Idle")
	elif estado == WALK:
		animated_sprite_2d.play("Walk")
	elif estado == JUMP:
		animated_sprite_2d.play("Jump")
	elif estado == ATTACK:
		animated_sprite_2d.play("Attack")
	elif estado == HURT:
		animated_sprite_2d.play("Hurt")
	elif estado == DEAD:
		animated_sprite_2d.play("Death")
		return
	
	if ultima_direccion == 1:
		animated_sprite_2d.flip_h = false
	elif ultima_direccion == -1:
		animated_sprite_2d.flip_h = true

func add_to_inventory(itemName, value):
	# Si el ítem ya está en el inventario, suma su valor.
	if inventory.has(itemName):
		inventory[itemName] += value
	# Si no, agrégalo con su valor inicial.
	else:
		inventory[itemName] = value
	print("Inventario: ", inventory)


func _on_animated_sprite_2d_animation_finished() -> void:
	pass # Replace with function body.
