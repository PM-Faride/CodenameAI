extends Node

var can_camera_move = true


var is_pushing : bool = false
var box_position_diff: Vector3 = Vector3(0,0,0)


var camera_follow_speed: float = 4

# export_group("Camera")
# export_range(0.0, 1.0) var mouse_sensitivity : float 
# var mouse_sensitivity : float = 0.004
