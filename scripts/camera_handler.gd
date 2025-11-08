extends Node3D

@export var player : Node3D
@export var mainCamera : Camera3D
@export var rightRoomCamera : PhantomCamera3D
@export var secondRoomCamera : PhantomCamera3D
@export var thirdRoomCamera : PhantomCamera3D
@export var corridorCamera : PhantomCamera3D
#@export var thirdRoomFOV : float
#@export var otherRoomsFOV : float
#@export var sensorWidth : float
#@export var renderRes : Array
#@export var focalLength : float

var sensorHeight : float
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	#sensorHeight = sensorWidth / (renderRes[0] / renderRes[1])
	#mainCamera.fov = 2 * atan(sensorHeight / 2 * focalLength) * (180 / PI)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_second_room_enterance_body_entered(body: Node3D) -> void:
	if player.velocity.x < 0:
		secondRoomCamera.set_priority(1)
		rightRoomCamera.set_priority(0)

	elif player.velocity.x > 0:
		secondRoomCamera.set_priority(0)
		rightRoomCamera.set_priority(1)

func _on_second_room_enterance_body_exited(body: Node3D) -> void:
	if player.velocity.x < 0:
		secondRoomCamera.set_priority(1)
		rightRoomCamera.set_priority(0)

	elif player.velocity.x > 0:
		secondRoomCamera.set_priority(0)
		rightRoomCamera.set_priority(1)

func _on_third_room_enterance_body_entered(body: Node3D) -> void:
	if player.velocity.x < 0:
		#mainCamera.fov = thirdRoomFOV
		thirdRoomCamera.set_priority(1)
		secondRoomCamera.set_priority(0)

	elif player.velocity.x > 0:
		thirdRoomCamera.set_priority(0)
		secondRoomCamera.set_priority(1)	

func _on_third_room_enterance_body_exited(body: Node3D) -> void:
	if player.velocity.x < 0:
		#mainCamera.fov = otherRoomsFOV
		thirdRoomCamera.set_priority(1)
		secondRoomCamera.set_priority(0)

	elif player.velocity.x > 0:
		#mainCamera.fov = thirdRoomFOV
		#mainCamera.fov = otherRoomsFOV
		thirdRoomCamera.set_priority(0)
		secondRoomCamera.set_priority(1)
	
	
func _on_forth_room_enternace_body_entered(body: Node3D) -> void:
	if player.velocity.x < 0:
		#mainCamera.fov = otherRoomsFOV
		corridorCamera.set_priority(1)
		thirdRoomCamera.set_priority(0)

	elif player.velocity.x > 0:
		corridorCamera.set_priority(0)
		thirdRoomCamera.set_priority(1)

func _on_forth_room_enternace_body_exited(body: Node3D) -> void:
	if player.velocity.x < 0:
		corridorCamera.set_priority(1)
		thirdRoomCamera.set_priority(0)

	elif player.velocity.x > 0:
		#mainCamera.fov = thirdRoomFOV
		corridorCamera.set_priority(0)
		thirdRoomCamera.set_priority(1)
