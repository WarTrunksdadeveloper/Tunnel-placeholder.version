extends CharacterBody2D


const SPEED = 295.0
const JUMP_VELOCITY = -500.0
@onready var sprite_2d: AnimatedSprite2D = $Sprite2D


func _physics_process(delta: float) -> void:
	#Anims
	if (velocity.x > 1 || velocity.x < -1) :
		sprite_2d.animation = "running_walking"
	else:
		sprite_2d.animation = "idle"
	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		sprite_2d.animation = "jump"
	# Handle jump.
	if Input.is_action_just_pressed("dir.up") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("dir.left", "dir.right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, 20)

	move_and_slide()
#turning
	var isFaceleft = velocity.x < 0 
	sprite_2d.flip_h = isFaceleft
