extends Node2D

@export var a_player:Player

@onready var player:Player = a_player
@onready var camera:Camera2D = player.get_node("Camera2D")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if (player == null):
		print("ERROR:",self,"cannot find the player")
		return
	camera.enabled = true


func update_player(pos:Vector2,direction:Player.Direction) -> void: #更新传送后玩家的位置
	player.global_position = pos
	player.Direct = direction
	camera.reset_smoothing()
	camera.force_update_scroll()
