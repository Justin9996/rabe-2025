class_name Teleporter
extends Interactable

enum InteractDoor{
	in_door = +1,
	out_door = -1,
	other = 0,
}

@onready var sprite:AnimatedSprite2D = $AnimatedSprite2D
#@onready var player:Player = get_parent().player
@export_file("*.tscn") var path:String
@export var entry_point: String
@export var Door : InteractDoor
var player:Player

func _ready() -> void:
	call_deferred("start_load")


func start_load()->void:
	player = get_parent().player
	if player == null:
		print("ERROR: Teleporter cannot find player in parent.")
		queue_free() #如果找不到Player节点直接释放本节点
		return # 终止函数执行，避免后续错误



func interact()->void:
	#player = get_parent().player
	super()
	sprite.speed_scale=1.0
	sprite.play("opendoor")
	var child_node1 = get_node("../Player")
	var child_node2 = get_node("../Nanmin")
	if(Door == InteractDoor.in_door):
		if (child_node1 != null):
			get_node("../Player").in_door()
		if (child_node2 != null):
			get_node("../Nanmin").in_door()
		
	elif(Door == InteractDoor.out_door):
		if (child_node1 != null):
			get_node("../Player").out_door()
		if (child_node2 != null):
			get_node("../Nanmin").out_door()
	$Door.play()
	await $Door.finished
	Game.change_scene(path,entry_point)

func inside()->void:
	print("DEBUG:approx equal")
	sprite.speed_scale=1.0
	sprite.play("closedoor")
	
