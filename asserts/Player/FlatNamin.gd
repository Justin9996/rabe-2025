extends Player

@onready var flash = $Sprite2D.material
@onready var shadow: Sprite2D = $Shadow

@export var endpoint:Marker2D
#@onready var sprite_2d: Sprite2D = $Sprite2D
#@onready var animation_player: AnimationPlayer = $AnimationPlayer
#@onready var controlUI : CanvasLayer=$PauseUI
#@onready var interaction_icon = $question #交互时头上出现的问号
#
#@export var name_of_player :Player
#@export var Direct := Direction.Left

#
#enum Direction{
	#Left = -1,
	#Right = +1,
#}
#
#var gravity :=  ProjectSettings.get("physics/2d/default_gravity") as float
#const SPEED = 200#100
#const JUMP_VElOCITY = -700#300
#var interacting_with: Interactable
#var movement := Input.get_axis("ui_left","ui_right")
#var enter_door=false
#var exit_door=false
#var move : bool = true
var current_direction = 4
var direction2 = Vector2.DOWN
var active_directions = {}
func _ready() -> void:
	for enemy in get_tree().get_nodes_in_group("Enemies"):
		enemy.connect("dead",self.game_over)

func _physics_process(_delta: float) -> void:
	if (!enter_door and !exit_door and move):
		interaction_icon.visible = (interacting_with != null) #是否显示问
		
		if Input.is_action_just_pressed("ui_accept") and interacting_with:
			interacting_with.interact()
		
		var input_dir = Vector2(
		Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left"),
		Input.get_action_strength("ui_down") - Input.get_action_strength("ui_up")
	).normalized()
	
		update_direction_state("ui_up", Vector2.UP)
		update_direction_state("ui_down", Vector2.DOWN)
		update_direction_state("ui_left", Vector2.LEFT)
		update_direction_state("ui_right", Vector2.RIGHT)
		
		# 如果当前方向被释放，尝试切换到其他活跃方向
		if direction2 != Vector2.ZERO and not is_direction_active(direction2):
			direction2 = get_first_active_direction()
		# 应用移动
		velocity = direction2 * SPEED
		if(direction2 == Vector2.RIGHT):
			current_direction = 1
		if(direction2 == Vector2.UP):
			current_direction = 2
		if(direction2 == Vector2.LEFT):
			current_direction = 3
		if(direction2 == Vector2.DOWN):
			current_direction = 4
		if (input_dir.x != 0  ||  input_dir.y != 0):
			animation_player.play("running" + str(current_direction))
		else:
			animation_player.play("stand" + str(current_direction))
		
		
		#var scale_change = get_parent().scale
		#position = position.clamp(
		#Vector2($Camera2D.limit_left/scale_change.x, $Camera2D.limit_top/scale_change.y),
		#Vector2($Camera2D.limit_right/scale_change.x, $Camera2D.limit_bottom/scale_change.y),
	#)
	if(!move):
		animation_player.play("stand"+ str(current_direction))
		velocity = Vector2.ZERO
	if(enter_door):
		animation_player.play("running2")
		velocity = Vector2.ZERO
	if(exit_door):
		animation_player.play("running4")
		velocity = Vector2.ZERO
	var scale_change = get_parent().scale
	position = position.clamp(
		Vector2($Camera2D.limit_left/scale_change.x, $Camera2D.limit_top/scale_change.y),
		Vector2($Camera2D.limit_right/scale_change.x, $Camera2D.limit_bottom/scale_change.y),
	)
	move_and_slide()

func update_direction_state(action_name, direction):
	if Input.is_action_just_pressed(action_name):
		active_directions[direction] = true
		direction2 = direction  # 新按下的方向优先
	elif Input.is_action_just_released(action_name):
		active_directions.erase(direction)

func is_direction_active(direction):
	return active_directions.has(direction)


func get_first_active_direction():
	for direction in [Vector2.UP, Vector2.DOWN, Vector2.LEFT, Vector2.RIGHT]:
		if active_directions.has(direction):
			return direction
	return Vector2.ZERO


func _input(event: InputEvent) -> void:
	#if(event.is_action_pressed("ui_fly")):
		#if current_direction == 1:
			#position.x += 100
		#if current_direction == 3:
			#position.x -= 100
		#if current_direction == 4:
			#position.y += 100
		#if current_direction == 2:
			#position.y -= 100
	pass



func game_over() -> void:
	print("game over")
	move = false
	#flash.set_shader_parameter("flash_amount",0.6)
	await get_tree().create_timer(0.5).timeout
	
	#TODO 播放受击音效
	
	var tween_flash := create_tween()
	var y = position.y
	tween_flash.tween_property(self,"position",position - Vector2(0,20),0.05).set_trans(Tween.TRANS_QUAD)
	tween_flash.tween_method(
		func(value):
			flash.set_shader_parameter("flash_amount",value),
			0.0,
			0.6,
			0.1)
			
	await tween_flash.finished
	var tween := create_tween()
	tween.tween_property(self,"position",position + Vector2(0,20),0.05).set_trans(Tween.TRANS_QUAD)
	tween.tween_method(
		func(value):
			flash.set_shader_parameter("flash_amount",value),
			0.6,
			0.0,
			0.1)
			
	await tween.finished
	Game.emit_signal("end")

	
	
