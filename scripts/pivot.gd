extends Node3D

@export var player: CharacterBody3D


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Global.is_pushing:
	
	# Calculate new position relative to the pivot		
		global_position = player.global_position + Global.box_position_diff
		$"../StaticBody3D/CollisionShape3D".disabled = true
		
