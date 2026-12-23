extends CharacterBody2D

#Speed and jump
const SPEED = 300.0
const JUMP_VELOCITY = -500.0 # Originally -400.0
var gameOver = false

# Animation
@onready var anim = $AnimationPlayer

# Get the gravity from the project settings to be synced with RigidBody nodes.
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

# Presents
var canDepositPresent = false
@onready var present_spawn_point: Marker2D = $"Present Spawn Point"
const PRESENT_SCENE: PackedScene = preload("res://Assets/present.tscn")
@export var presentSprites: Array[Texture2D] = []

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
			
		# Handle Present Deposits
		if Input.is_action_just_pressed("ui_up") and canDepositPresent:
			
			# Instantiate Present
			var present_instance = PRESENT_SCENE.instantiate()
			# Access Sprite, set random sprite based on array
			var sprite = present_instance.get_node("Sprite2D")
			sprite = presentSprites[randi_range(0, 3)]
			# Add to scene
			add_child(present_instance)
			# Set at spawn point
			present_instance.global_position = present_spawn_point.global_position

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
	
	# Collision Detection
	for i in get_slide_collision_count():
		# Check for collision
		var collision := get_slide_collision(i)
		# Get the collider you collided with
		var collider := collision.get_collider()
		# Null check and check collider name
		if collider and collider.name == "Present Zone":
			print("You're in a present zone!")

		
	
