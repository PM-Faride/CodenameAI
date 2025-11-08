extends Area3D

@export var rain : MeshInstance3D
@export var queue_free_objs : Array[Node3D]


func _on_body_entered(body: Node3D) -> void:
	if "Player" in body.get_groups():
		rain.queue_free()
		for item in queue_free_objs:
			item.queue_free()
