class_name FloatingOrigin
extends Node
## 500 m XZ Floating-Origin rebasing snapped to 128 m chunk multiples.
## Eliminates 32-bit floating-point jitter past 100+ km.

signal origin_shifted(offset: Vector3)

const REBASE_DISTANCE_M: float = 500.0
const SNAP_CHUNK_M: float = 128.0
const ORIGIN_GROUP: StringName = &"floating_origin"
const SHADER_GLOBAL_NAME: StringName = &"world_origin_offset"

var cumulative_offset: Vector3 = Vector3.ZERO
var rebase_count: int = 0


func check_and_rebase(focus_pos: Vector3, world_root: Node3D) -> Vector3:
	var horiz_dist := Vector2(focus_pos.x, focus_pos.z).length()
	if horiz_dist < REBASE_DISTANCE_M:
		return Vector3.ZERO
	var snap_x := roundf(focus_pos.x / SNAP_CHUNK_M) * SNAP_CHUNK_M
	var snap_z := roundf(focus_pos.z / SNAP_CHUNK_M) * SNAP_CHUNK_M
	if absf(snap_x) < 1.0 and absf(snap_z) < 1.0:
		return Vector3.ZERO
	var offset := Vector3(snap_x, 0.0, snap_z)
	cumulative_offset += offset
	rebase_count += 1

	# Shift all direct world_root children in XZ, preserving mountain altitude Y
	if world_root != null:
		for child in world_root.get_children():
			if child is Node3D:
				child.position -= offset

	# Sync RigidBody3D nodes through PhysicsServer3D
	for node in get_tree().get_nodes_in_group(ORIGIN_GROUP):
		if node is RigidBody3D:
			var rb := node as RigidBody3D
			var xform := rb.global_transform
			xform.origin -= offset
			PhysicsServer3D.body_set_state(rb.get_rid(), PhysicsServer3D.BODY_STATE_TRANSFORM, xform)
		elif node is Node3D and (world_root == null or not world_root.is_ancestor_of(node)):
			(node as Node3D).global_position -= offset

	RenderingServer.global_shader_parameter_set(SHADER_GLOBAL_NAME, cumulative_offset)
	origin_shifted.emit(offset)
	return offset
