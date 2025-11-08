extends RigidBody3D

@export var collider : CollisionShape3D
@export var player: CharacterBody3D
@export var bumpable_resource : Resource

#var collided_groups
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	self.physics_material_override.friction = bumpable_resource.friction
	self.mass = bumpable_resource.mass
	self.linear_damp = bumpable_resource.linear_damp
	self.angular_damp = bumpable_resource.angular_damp
	self.axis_lock_linear_x = bumpable_resource.lock_movement_x
	self.axis_lock_linear_y = bumpable_resource.lock_movement_y
	self.axis_lock_linear_z = bumpable_resource.lock_movement_z
	self.axis_lock_angular_x = bumpable_resource.lock_rotation_x
	self.axis_lock_angular_y = bumpable_resource.lock_rotation_y
	self.axis_lock_angular_z = bumpable_resource.lock_rotation_z
	if bumpable_resource.specify_center_mode() == 0:
		self.center_of_mass_mode = RigidBody3D.CENTER_OF_MASS_MODE_AUTO
	else:
		self.center_of_mass_mode = RigidBody3D.CENTER_OF_MASS_MODE_CUSTOM
	self.center_of_mass = bumpable_resource.center_of_mass
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Global.is_pushing:
		global_position = player.global_position
