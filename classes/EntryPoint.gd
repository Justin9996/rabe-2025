class_name EntryPoint
extends Marker2D
# 玩家传送后应该在哪个位置


@export var direction := Player.Direction.Right
@export var door:Teleporter

#@onready var player:Player = get_parent().player

var player:Player
func _ready() -> void:
	add_to_group("entry_points")
	
	call_deferred("start_load")
	call_deferred("inside")


func start_load()->void:
	player = get_parent().player
	if player == null:
		print("ERROR:",self," cannot find player in parent.")
		queue_free() #如果找不到Player节点直接释放本节点
		return # 终止函数执行，避免后续错误


func change_direction()->void:
	pass



func inside()->void:
	if player == null or door == null:
		pass
	elif player.position.is_equal_approx(self.position):
		door.inside()
