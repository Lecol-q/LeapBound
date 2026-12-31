extends CharacterBody3D


const SPEED = 5.0
const JUMP_VELOCITY = 4.5
const MAX_CHARGE = 5

var charge = 2.0
var is_charging = false

@onready var platform_generate = get_node("../PlatformGeneration")

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle charge jump.
	if Input.is_action_just_pressed("Jump") and is_on_floor():
		is_charging = true
		charge = 2.0
	
	# holding jump
	if Input.is_action_pressed("Jump") and is_charging:
		charge += 2.5 * delta
		charge = min(charge, MAX_CHARGE)
		print("charge: ", charge) # for debugging
		
	if Input.is_action_just_released("Jump") and is_on_floor():	
		velocity.y = charge
		velocity.z = 2
		print("Forward" , velocity.z) # for debugging
		charge = 2.0
		is_charging = false
		
	if is_on_floor() and not is_charging:
		velocity.z = move_toward(velocity.z, 0, 20 * delta)
		platform_generate.generate()

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		# velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()
