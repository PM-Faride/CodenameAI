extends Resource

class_name bumpable_types 

@export_group("Lock Axis")
@export var lock_rotation_x : bool
@export var lock_rotation_y : bool
@export var lock_rotation_z : bool
@export var lock_movement_x : bool
@export var lock_movement_y : bool
@export var lock_movement_z : bool

@export_group("Damp")
@export var angular_damp : float
@export var linear_damp : float

@export_group("Physics")
@export var mass : float
@export var friction : float

@export var center_of_mass : Vector3
@export var center_of_mass_mode : modes

enum modes {
	AUTO,
	CUSTOM
}

func specify_center_mode():
	return center_of_mass_mode
#@export var gravity : float
#@export var push_force : float
