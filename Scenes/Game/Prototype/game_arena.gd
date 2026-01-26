class_name GameArenaV1 extends Node2D

@export var darkness: Polygon2D
@export var darkness_cameras: Array[Polygon2D]
@export var killer: CollisionObject2D
@export var pray: CharacterBody2D
@export var camera: Camera2D
@export var move_line: Line2D
@export var move_line_upper: Line2D
@export_group("Polygon")
@export var polygon_size1 = 450
@export var polygon_size2 = 20
@export var polygon_count1 = 300
@export var polygon_count2 = 50

var darkness_rotation = 0.0
var polygons = 1:
	set(x):
		if x >= 1:
			polygons = x
			darkness.polygons.resize(x)
var counter = 0
var camera_tween: Array[Tween]
var darkness_camera_move_angle := 0.0

func _ready():
	polygons = 1
	_draw_main_polygon(killer.position)
	killer.goal = pray
	_add_point_to_line(pray.position)
	for camera_node in darkness_cameras:
		var size = camera_tween.size()
		camera_tween.push_back(camera_node.create_tween())
		var tween = camera_tween[size]
		tween.tween_property(self, "darkness_camera_move_angle", -PI/8, 3.0).set_delay(5.0)
		tween.tween_property(self, "darkness_camera_move_angle", 0, 3.0).set_delay(5.0)
		tween.set_loops()

func _physics_process(_delta):
	_draw_main_polygon(killer.position)
	var x = 0
	for dark_cam in darkness_cameras:
		_draw_extra_polygons(dark_cam.global_position, x)
		x += 1
	#var polygon_verts = darkness.polygon
	#darkness.polygon = polygon_verts
	darkness_rotation = killer.position.angle_to_point(pray.position) - PI / 4
	var killa_pray_vector = (pray.position - killer.position).normalized()
	var killa_pray_distance = min(killer.position.distance_to(pray.position), 400.0)
	camera.drag_horizontal_offset = killa_pray_vector.x * killa_pray_distance / 400.0
	camera.drag_vertical_offset = killa_pray_vector.y * killa_pray_distance / 400.0
	if counter > 5:
		counter = 0
		_add_point_to_line(pray.position)
	else:
		counter += 1

func _draw_main_polygon(killer_offset: Vector2):
	var polygon_verts = darkness.polygon
	var physics_space = get_world_2d().direct_space_state
	var indexes_array: PackedInt32Array = []
	polygon_verts.resize(polygon_count1 + polygon_count2)
	var fract = PI / (polygon_count1 - 1) / 2
	for i in polygon_count1:
		var angle = fract * i + darkness_rotation
		var rotat_vec := Vector2(polygon_size1 * cos(angle), polygon_size1 * sin(angle))
		var query = PhysicsRayQueryParameters2D.create(killer.global_position, killer.global_position + rotat_vec, 1)
		var outcome = physics_space.intersect_ray(query)
		if outcome:
			rotat_vec = outcome.position - killer.global_position
			if rotat_vec.length() <= polygon_size2:
				rotat_vec = Vector2(polygon_size2 * cos(angle), polygon_size2 * sin(angle))
		polygon_verts.set(i, killer_offset + rotat_vec)
		indexes_array.push_back(i)
	fract = PI / (polygon_count2 - 1) / 2
	for i in polygon_count2:
		var angle = (PI / 2) - (fract * i) + darkness_rotation
		var rotat_vec = Vector2(polygon_size2 * cos(angle), polygon_size2 * sin(angle))
		polygon_verts.set(i + polygon_count1, killer_offset + rotat_vec)
		indexes_array.push_back(i + polygon_count1)
	darkness.polygon = polygon_verts
	darkness.polygons[0] = indexes_array

func _draw_extra_polygons(pos: Vector2, id: int = -1):
	if id < 0:
		return
	var polygon_verts = darkness_cameras[id].polygon
	var physics_space = get_world_2d().direct_space_state
	var indexes_array: PackedInt32Array = []
	polygon_verts.resize(polygon_count1 + polygon_count2)
	var fract = PI / (polygon_count1 - 1) / 2
	for i in polygon_count1:
		var angle = fract * i + darkness_camera_move_angle
		var rotat_vec := Vector2(polygon_size1 * cos(angle), polygon_size1 * sin(angle))
		var query = PhysicsRayQueryParameters2D.create(pos, pos + rotat_vec, 1)
		var outcome = physics_space.intersect_ray(query)
		if outcome:
			rotat_vec = outcome.position - pos
			if rotat_vec.length() <= polygon_size2:
				rotat_vec = Vector2(polygon_size2 * cos(angle), polygon_size2 * sin(angle))
		polygon_verts.set(i, rotat_vec)
		indexes_array.push_back(i)
	fract = PI / (polygon_count2 - 1) / 2
	for i in polygon_count2:
		var angle = (PI / 2) - (fract * i) + darkness_camera_move_angle
		var rotat_vec = Vector2(polygon_size2 / 2.0 * cos(angle), polygon_size2 / 2.0 * sin(angle))
		polygon_verts.set(i + polygon_count1, rotat_vec)
		indexes_array.push_back(i + polygon_count1)
	darkness_cameras[id].polygon = polygon_verts

func _add_point_to_line(pos: Vector2):
	move_line.add_point(pos)
	move_line_upper.add_point(pos)
	if move_line.get_point_count() > 200:
		move_line.remove_point(0)
		move_line_upper.remove_point(0)

func _pray_killzone_check(area: Node2D):
	if area.get_instance_id() == pray.get_instance_id():
		GM.call_deferred("_change_scene", 0)
