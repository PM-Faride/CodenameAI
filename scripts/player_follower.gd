extends Camera3D

@export var follow_offset: Vector3 = Vector3(-8, 3.75, 0)  # Offset from the playuer

@export var player : CharacterBody3D

# var follow_speed: float = 4
var desired_position : Vector3 = Vector3.ZERO

func _ready() -> void:
	global_position = player.global_position + follow_offset
	# follow_speed = Global.camera_follow_speed

func _physics_process(delta: float) -> void:
	# print(Global.can_camera_move)
	desired_position = player.global_position + follow_offset
	global_position.x = lerp(global_position.x, desired_position.x, Global.camera_follow_speed * delta)
	if Global.can_camera_move and player:
		global_position.z = lerp(global_position.z, desired_position.z, Global.camera_follow_speed * delta)
		
