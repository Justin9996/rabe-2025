class_name Player
extends CharacterBody2D

enum Direction{
	Left = -1,
	Right = +1,
}

var gravity :=  ProjectSettings.get("physics/2d/default_gravity") as float
const SPEED = 100
const JUMP_VElOCITY = 300
var interacting_with: Interactable
var movement := Input.get_axis("ui_left","ui_right")
var enter_door=false
var exit_door=false
var move : bool = true

@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer
#@onready var controlUI : CanvasLayer=$PauseUI
@onready var interaction_icon = $question #交互时头上出现的问号

@export var name_of_player :Player
@export var Direct := Direction.Left

func _ready() -> void:
	animation_player.connect("animation_finished",self._out_door_finished)
	Game.connect("talk",self._on_npc_talk)
	Game.connect("notalk",self._on_npc_notalk)
	Game.connect("turn",self._on_npc_turn)
	Game.connect("transmit",self._on_npc_transmit)
	Game.connect("visible",self._on_npc_visible)


func _physics_process(delta: float) -> void:
	if (!enter_door and !exit_door and move):
		interaction_icon.visible = (interacting_with != null) #是否显示问
		
		if Input.is_action_just_pressed("ui_accept") and interacting_with:
			interacting_with.interact()
		
		movement = Input.get_axis("ui_left","ui_right")
		velocity.x = movement * SPEED
		velocity.y += gravity * delta
		if is_on_floor() and Input.is_action_just_pressed("ui_up"):
			velocity.y += JUMP_VElOCITY
		
		
		if Input.is_action_pressed("ui_left"):
			Direct = Direction.Left
		if Input.is_action_pressed("ui_right"):
			Direct = Direction.Right
		
		if is_on_floor():
			if is_zero_approx(movement):
				animation_player.play("stand")
			else :
				animation_player.play("running")
		else :
			animation_player.play("jump")
		var scale_change = get_parent().scale
		position = position.clamp(
		Vector2($Camera2D.limit_left/scale_change.x, $Camera2D.limit_top/scale_change.y),
		Vector2($Camera2D.limit_right/scale_change.x, $Camera2D.limit_bottom/scale_change.y),
	)
	sprite_2d.flip_h = (Direct> 0)
	if(!move):
		animation_player.play("stand")
		velocity.x = 0
	if(enter_door):
		animation_player.play("indoor")
		velocity.x = 0
	if(exit_door):
		animation_player.play("outdoor")
		velocity.x = 0
	
	move_and_slide()

func _input(event: InputEvent) -> void:
	if(event.is_action_pressed("ui_down") && is_on_floor()):
		position.y += 2
	#if(event.is_action_pressed("ui_fly")):
		#position.x += 200 * Direct

func in_door() -> void:
	enter_door = true
	print("indoor")

func _out_door_finished(action:String):
	if action == "outdoor":
		exit_door = false

func out_door() -> void:
	exit_door = true

func _on_npc_talk() -> void:
	move = false

func _on_npc_notalk() -> void:
	move = true

func _on_npc_turn(directions: String) -> void:
	if(directions == "left"):
		Direct = Direction.Left
	if(directions == "right"):
		Direct = Direction.Right

func _on_npc_transmit(self_position:Vector2)-> void:
	self.position = self_position

func _on_npc_visible(be_visible:bool)-> void:
	self.visible = be_visible
	
