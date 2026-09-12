extends CharacterBody2D

@export var path_follow: PathFollow2D
@export var player: CharacterBody2D

@onready var enemy = $enemy
@onready var agent = $Home/NavigationAgent2D

signal dead

const speed_pixel = 40

var speed=0.01
var progress_ratio = 0.0

var target_pos := Vector2.ZERO
var home_pos := Vector2.ZERO
var direction: Vector2
var timeflag
var die:bool = false
var check:bool =false

var sit={
	"is_notice":false,
	"is_attack":false,
	"is_patient":false,
}
var state:int = 0

func _ready() -> void:
	add_to_group("Enemies")
	$Areas/Notice.connect("body_entered",notice)
	$Areas/Attack.connect("body_entered",attack)
	$Areas/Notice.connect("body_exited",unnotice)
	$Areas/Attack.connect("body_exited",unattack)
	$Areas/Patient.connect("body_exited",unpatient)
	$Areas/Patient.connect("body_entered",patient)
	$Timer.connect("timeout",timeout)
	var path_length = path_follow.get_parent().curve.get_baked_length()
	speed=speed_pixel/path_length

func timeout()->void:
	timeflag = true

func timecheck(t:float)->bool:
	if($Timer.is_stopped()):
		if(timeflag):
			timeflag = false
			return true
		else:
			$Timer.start(t)
			return false
	else:
		return false
		

func notice(body)->void:
	if body is Player:
		print("notice")
		sit["is_notice"]=true

func unnotice(body)->void:
	if body is Player:
		sit["is_notice"]=false

func attack(body)->void:
	if body is Player:
		print("attack")
		sit["is_attack"]=true

func unattack(body)->void:
	if body is Player:
		print("unattack")
		sit["is_attack"] = false

func patient(body)->void:
	if body is Player:
		print("patient")
		sit["is_patient"] = true

func unpatient(body)->void:
	if body is Player:
		print("unpatient")
		sit["is_patient"] = false



func _process(delta:float)->void:
	if(state==0):
		fixpath(delta)
	if(state==1):
		stand1()
	if(state==2):
		chase(delta)
	if(state==3):
		stand3()
	if(state==4):
		back(delta)
	if(state==-1):
		stop()
	
	if(sit["is_notice"]==true and state==0):
		state = 1
	if(sit["is_notice"]==false and state == 1):
		state=0
	if(sit["is_notice"]==true and state == 1 and timecheck(2.0)):
		state = 2
	if(state == 2 and sit["is_patient"]==false):
		state = 3
	if(state == 3 and sit["is_patient"]==true):
		state = 2
	if(state == 3 and sit["is_patient"]==false and timecheck(4.0)):
		state = 4
	if(state == 4 and sit["is_notice"]==true):
		state = 1
	if(sit["is_attack"]==true):
		state = -1
	move_and_slide()
	






func fixpath(delta)->void: #状态0
	progress_ratio += speed * delta
	if progress_ratio > 1.0:
		progress_ratio -= 1.0
	# 设置路径运动的百分比
	path_follow.progress_ratio = progress_ratio
	position = path_follow.position
	if(progress_ratio<0.5 and(enemy.flip_h == false)):
		enemy.flip_h = true
	if(progress_ratio>0.5 and(enemy.flip_h == true)):
		enemy.flip_h = false
	enemy.play("running")

func stand1()->void:#状态1
	velocity = Vector2.ZERO
	enemy.play("idle3")
	if enemy.frame == 4 and not check:
		check = true
		enemy.flip_h = not enemy.flip_h
	if enemy.frame == 5:
		check=false
	#await get_tree().create_timer(3.0).timeout

func chase(delta)->void:#状态2
	enemy.play("running")
	target_pos = player.position
	agent.set_target_position(target_pos)
	if agent.is_navigation_finished():
		state = 4
	else:
		var next_pos = agent.get_next_path_position()
		direction = (next_pos - global_position).normalized()
		if direction.x<0:
			enemy.flip_h = false
		else:
			enemy.flip_h = true
		velocity = direction * agent.max_speed
		enemy.play("running")
		
	   
func back(delta)->void:#状态4
	enemy.play("running")
	target_pos = path_follow.position
	agent.set_target_position(target_pos)
	direction = (target_pos - global_position).normalized()
	if direction.x<0:
			enemy.flip_h = false
	else:
		enemy.flip_h = true
	velocity = direction * agent.max_speed
	enemy.play("running")
	if agent.is_navigation_finished():
		state = 0

func stand3()->void:#状态3
	velocity = Vector2.ZERO
	enemy.play("idle3")
	if enemy.frame == 4 and not check:
		check = true
		enemy.flip_h = not enemy.flip_h
	if enemy.frame == 5:
		check=false

func stop()->void:#-1
	if die:
		return
	die=true
	emit_signal("dead")
	velocity=Vector2.ZERO
	enemy.play("attack")
	await enemy.animation_finished
	enemy.play("idle3")
	#添加死亡机制
	
