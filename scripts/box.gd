extends StaticBody3D
class_name box


@export var rotation_speed = 2.0  # Radians per second
@export var radius = 100.0  # Distance from the pivot point
var angle = 0.0

@export var player: CharacterBody3D
var collided_groups
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Global.is_pushing:
	# Calculate new position relative to the pivot		
		global_position = player.global_position + Global.box_position_diff
		$CollisionShape3D.disabled = true
		
