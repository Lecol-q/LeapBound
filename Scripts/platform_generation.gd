extends Node

class_name PlatformGeneration
var mesh : MeshInstance3D
var size_depth : int = 1
var size_width : int = 2
var mesh_resolution : int = 2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func generate():
	var plane_mesh = PlaneMesh.new()
	plane_mesh.size = Vector2(size_width, size_depth)
	var material = StandardMaterial3D.new()
	plane_mesh.material = material
	
	var surface = SurfaceTool.new()
	surface.create_from(plane_mesh, 0)
	
	mesh = MeshInstance3D.new()
	mesh.mesh = surface.commit()
	mesh.create_trimesh_collision()
	mesh.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	mesh.add_to_group("NavSource")
	add_child(mesh)
	
	mesh.position = Vector3(0, 0, 2)
