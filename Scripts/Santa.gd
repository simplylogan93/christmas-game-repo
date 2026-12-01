extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -500.0 # Originally -400.0
var gameOver = false

# Get the gravity from the project settings to be synced with RigidBody nodes.
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

@onready var anim = $AnimationPlayer

func SetGameOver():
	gameOver = true
	velocity = Vector2.ZERO
	anim.play("Stuck")

func _physics_process(delta):
	
	if not gameOver:
		
		# Set idle state when on floor and not moving
		if velocity == Vector2.ZERO && is_on_floor():
			anim.play("Idle")
			pass
			
		# Add the gravity.
		if not is_on_floor():
			velocity.y += gravity * delta

		# Handle Jump.
		if Input.is_action_just_pressed("ui_accept") and is_on_floor():
			velocity.y = JUMP_VELOCITY
			anim.play("Jump")

		# Get the input direction and handle the movement/deceleration.
		# As good practice, you should replace UI actions with custom gameplay actions.
		var direction = Input.get_axis("ui_left", "ui_right")
		
		# Flip sprite when facing left/right
		if direction == -1:
			get_node("AnimatedSprite2D").flip_h = true
		
		if direction == 1:
			get_node("AnimatedSprite2D").flip_h = false
			
		# Movement
		if direction:
			velocity.x = direction * SPEED
			if anim.current_animation != "Jump":
				anim.play("Run")
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
