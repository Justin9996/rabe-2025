extends Sprite2D  # 或其他 2D 节点

# 旋转速度（弧度每秒），可以在编辑器中调整
@export var rotation_speed := 5.0

# 目标位置，可在代码中动态设置
var target_position:Vector2 = Vector2.ZERO

func _ready():
	target_position = get_parent().endpoint.global_position
	rotation += deg_to_rad(90)
	moving()

func _process(delta):
	# 计算目标角度（从当前位置到目标位置）
	var target_angle = get_angle_to_target()
	
	# 使用lerp_angle实现平滑旋转
	rotation = lerp_angle(rotation, target_angle, rotation_speed * delta)

func get_angle_to_target() -> float:
	# 计算目标方向向量
	var direction = target_position - global_position
	
	# 计算目标角度（弧度）
	return atan2(direction.y, direction.x)

# 方法：设置目标坐标
func set_target_position(new_target: Vector2):
	target_position = new_target

# 方法：设置目标节点（如果目标是一个节点）
func set_target_node(target_node):
	if target_node:
		target_position = target_node.global_position

func moving():
	var tween = create_tween().set_loops()
	var dirc:Vector2 =target_position - position
	dirc = dirc.normalized()
	tween.tween_property(self,"position",20 * dirc,0.5)
	tween.tween_property(self,"position",-20 * dirc,0.5)
