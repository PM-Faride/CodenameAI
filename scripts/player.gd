extends CharacterBody3D

var camera_input_direction = Vector2.ZERO
var mouse_sensitivity : float = 0.25

# @onready var camera_pivot: Node3D = %CameraPivot
# @onready var skin: Skeleton3D = %Skeleton3D
@onready var animation: AnimationPlayer = $Animation
# @onready var wall_detector : RayCast3D = $WallDetector
@onready var collider : CollisionShape3D = $CollisionShape3D
@onready var raycast : RayCast3D = $RayCast3D

@export var camera: Camera3D
# @export var raycast_length: float = 2.5
@export var push_force : float = 5
#@export var moving_time : float = 10


@export_group("Move")
@export var walk_speed : float = 5
@export var push_walk_speed : float = 1.5
@export var acceleration : float = 20
@export var rotation_speed : float = 12
@export var push_rotation_speed : float = 6
@export var sprint_speed : float = 16
@export var jump_strength : float = 5
@export var gravity : float = 9.8

## footstep sound
@onready var footstep_audio_player = $FootstepAudio
@export var street_footstep : Array[AudioStreamMP3]
@export var subway_footstep : Array[AudioStreamMP3]
@export var breathing_sound : AudioStreamMP3
@export var step_interval : float = 0.4  # فاصله زمانی بین صداهای قدم

var step_timer = 0.0
#var current_env : String = "street"
var current_sounds : Array

var input_direction : Vector2
var forward : Vector3
var right : Vector3
var move_direction : Vector3 = Vector3.ZERO
#var direction : Vector3 = Vector3.ZERO
var player_last_direction : Vector3
var target_angle : float
var speed : float
var rotate_speed : float
var y_velocity : float = 0
var is_starting_jump : bool
var local_forward : Vector3 
var push_direction: Vector3
var push_position : Vector3
#var timer:Timer

var collision
#var collided_object : RigidBody3D
var collided_object
var collided_object_groups
var is_jumping = false

var collider_height : float

var current_sound : String = "street"
func _ready():
	#footstep_audio_player.volume_db = -30
	current_sounds = street_footstep
	collider_height = collider.shape.height
	input_direction = Vector2.ZERO
	move_direction = Vector3.ZERO
	player_last_direction = Vector3.BACK
	

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("left_button"):
		Input.mouse_mode= Input.MOUSE_MODE_CAPTURED
	if event.is_action_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		
	
# ... (rest of your code remains unchanged)

func _physics_process(delta: float) -> void:
	# Existing code for movement, jumping, etc.
	if is_on_floor():
		collider.shape.height = collider_height

		## Setting speed
		if Input.is_action_pressed("sprint") and not Global.is_pushing:
			speed = sprint_speed
			# Start breathing sound when running
			if not footstep_audio_player.playing or footstep_audio_player.stream != breathing_sound:
				footstep_audio_player.stream = breathing_sound
				footstep_audio_player.volume_db = -25 # Adjust as needed
				footstep_audio_player.play()
		else:
			# Stop breathing sound when not running
			if footstep_audio_player.stream == breathing_sound and footstep_audio_player.playing:
				footstep_audio_player.stop()
			if Global.is_pushing:
				speed = push_walk_speed
				rotate_speed = push_rotation_speed
			else:
				speed = walk_speed
				rotate_speed = rotation_speed

		input_direction = Input.get_vector("left", "right", "up", "down")
		forward = camera.global_basis.z
		right = camera.global_basis.x

		move_direction = input_direction.y * forward + input_direction.x * right
		move_direction.y = 0.0
		move_direction = move_direction.normalized()

		if move_direction:
			velocity.x = move_direction.x * speed
			velocity.z = move_direction.z * speed
		else:
			velocity.x = move_toward(velocity.x, 0, delta * 3)
			velocity.z = move_toward(velocity.z, 0, delta * 3)		
				
		if move_direction.length() > 0.2:
			step_timer -= delta
			if step_timer <= 0 and speed <= walk_speed: # Only play footstep when not running
				play_footstep()
				step_timer = step_interval
			player_last_direction = move_direction
			target_angle = Vector3.BACK.signed_angle_to(player_last_direction, Vector3.UP)
			global_rotation.y = lerp_angle(global_rotation.y, target_angle, rotate_speed * delta)
		else:
			step_timer = 0.0
	
		if Input.is_action_just_pressed("jump") and !is_jumping:
			is_jumping = true
			animation.play("JumpV2", 0.7)
			animation.speed_scale = 2
			await animation.animation_finished
			animation.speed_scale = 1
			velocity.y = jump_strength
			collider.shape.height = collider_height * 0.5

		if !is_jumping:
			if speed > walk_speed:
				animation.play("Run", 0.7)
			elif velocity.length() > 0:
				animation.play("Walk", 0.1)
			elif animation.current_animation != "Idle":
				animation.play("Idle", 0.5)

	else:
		velocity.y -= gravity * delta
		if is_jumping and !animation.is_playing() and animation.current_animation != "Fall":
			animation.play("Fall", 0.7)
			is_jumping = false

	move_and_slide()
	
	# ... (rest of your collision handling code remains unchanged)

func play_footstep():
	# Only play footstep sounds when not running
	var sounds = current_sounds
	if sounds.size() > 0:
		footstep_audio_player.stream = sounds[randi() % sounds.size()]
		if current_sound == "subway":
			footstep_audio_player.volume_db = footstep_audio_player.max_db
		else:	
			footstep_audio_player.volume_db = -30 # Adjust as needed
		footstep_audio_player.play()

func _on_ground_break_body_entered(body: Node3D) -> void:
	current_sounds = subway_footstep
	current_sound = "subway"
	# Ensure breathing sound continues if running
	if speed <= walk_speed and footstep_audio_player.stream == breathing_sound:
		footstep_audio_player.stop()
