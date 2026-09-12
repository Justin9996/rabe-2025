extends Area2D

@onready var gpu_instance: MultiMeshInstance2D = $MultiMeshInstance2D  # 使用 @onready 初始化
var player: CharacterBody2D
var multimesh: MultiMesh
var points: Array[Vector2] = []

@export var MAX_DISTANCE: float = 20.0  # 压力影响最大距离
@export var polygon: Polygon2D
@export var grass_num: int = 100

func _ready():
	# 配置MultiMesh
	multimesh = gpu_instance.multimesh
	multimesh.instance_count = grass_num
	
	# 生成随机位置
	var rng = RandomNumberGenerator.new()
	rng.randomize() # 一定要调用 randomize()，否则种子相同

	generate_random_points()

	#for i in range(multimesh.instance_count):
		#var position: Vector2 = Vector2(
			#rng.randf_range(-80, 80), 
			#rng.randf_range(-10, 10)
		#)
		#var transform: Transform2D = Transform2D(0, position)
		#multimesh.set_instance_transform_2d(i, transform)
		#multimesh.set_instance_custom_data(i, Color(0, 0, 0, 0))

func generate_random_points():
	points.clear()  # 清空之前的点

	# polygon 为 null 的情况，直接 return
	if not is_instance_valid(polygon):
		print("polygon 为 null，无法生成随机点")
		return


	var polygon_points = polygon.polygon

	if polygon_points.is_empty():
		print("Polygon 没有定义顶点，无法生成随机点")
		return

	var min_x = INF
	var max_x = -INF
	var min_y = INF
	var max_y = -INF

	for point in polygon_points:
		min_x = min(min_x, point.x)
		max_x = max(max_x, point.x)
		min_y = min(min_y, point.y)
		max_y = max(max_y, point.y)
	
	var rect = Rect2(Vector2(min_x, min_y), Vector2(max_x - min_x, max_y - min_y))

	var rng = RandomNumberGenerator.new()
	rng.randomize()

	while points.size() < grass_num:
		var random_point = Vector2(
			rng.randf_range(rect.position.x, rect.end.x),
			rng.randf_range(rect.position.y, rect.end.y)
		)

		# 确认点是否在多边形内
		if Geometry2D.is_point_in_polygon(random_point, polygon_points):
			points.append(random_point)
	var i = 0
	for point in points:
		var transforms: Transform2D = Transform2D(0, point)
		multimesh.set_instance_transform_2d(i, transforms)
		multimesh.set_instance_custom_data(i, Color(0, 0, 0, 0))
		i+=1




func handle_body_enter(body: PhysicsBody2D):
	player = body
	print("Player entered the grass")


func handle_body_exit(body: PhysicsBody2D):
	if player == body:
		player = null
		reset_all_pressure()
	print("Player left the grass")


func calculate_pressure(distance: float) -> float:
	# 距离越近压力值越大
	return clampf(1.0 - (distance / MAX_DISTANCE), 0, 1)


func reset_all_pressure():
	# 重置所有实例的压力值
	for i in range(multimesh.instance_count):
		multimesh.set_instance_custom_data(i, Color(0, 0, 0, 0))


func _process(_delta: float):
	if player == null:
		return
	
	var player_pos: Vector2 = player.global_position
	
	# 更新所有实例的压力值
	for i in range(multimesh.instance_count):
		var transforms: Transform2D = multimesh.get_instance_transform_2d(i)
		var grass_pos: Vector2 = to_global(transforms.origin) # 使用 to_global
		var dist_vec: Vector2 = grass_pos - player_pos
		
		var distance: float = dist_vec.length()
		var pressure: float = sign(dist_vec.x) * calculate_pressure(distance)
		multimesh.set_instance_custom_data(i, Color(pressure, 0, 0, 0))
