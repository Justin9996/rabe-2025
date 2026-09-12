extends Node

const CONFIG_PATH := "user://config.ini"


enum VOICE{
	Master=0,
	Music=1,
	SFX=2,
	Video=3
}

enum AUDIO{
	MainTheme=0,
	UIHold=1,
	UIClick=2,
	Chasing=3,
	Goodbye=4,
	Regret=5
}

const duration=0.5
const voice_duration = 0.5
#const appear_duration = 0.5
@onready var color_rect: ColorRect = $ColorRect
@onready var anim:AnimationPlayer = $AnimationPlayer

var scene:String = "1"
var entry:String
var can_go_to_secondfloor: bool = false



#signal fullscreen_on
#signal fullscreen_off
signal talk
signal notalk
signal turn(directions: String)
signal transmit(self_position:Vector2)
signal visible(is_visible:bool)
signal end


func _ready() ->void:
	color_rect.visible = false
	
	load_config()

func change_scene(path:String,entry_point:String) ->void:
	if path == "uid://xw4s7h03p2wa":
		$GlobalAudio/Chasing.play()
		$GlobalAudio/Goodbye.stop()
		$GlobalAudio/MainTheme.stop()
	elif path == "uid://3dyr1wh6hyh3":
		$GlobalAudio/Chasing.stop()
		$GlobalAudio/Goodbye.play()
		$GlobalAudio/MainTheme.stop()
	else:
		$GlobalAudio/Chasing.stop()
		$GlobalAudio/Goodbye.stop()
		$GlobalAudio/MainTheme.play()
	var tree := get_tree()
	Game.scene = path
	Game.entry = entry_point
	save_config()
	
	color_rect.visible = true
	anim.play("in")
	await anim.animation_finished
	#var tween_in := create_tween()
	##tween_in.tween_property(color_rect,"color:a",1,duration)
	#tween_in.tween_method(cutoff,0,1,duration)
	#await tween_in.finished
	print("CHANGE SCENE:",Game.scene)
	tree.change_scene_to_file(path)# 里频繁报错
	await tree.tree_changed
	
	for node in tree.get_nodes_in_group("entry_points"):
		if node.name == entry_point:
			tree.current_scene.update_player(node.global_position,node.direction)
			break
	
	#var tween_out := create_tween()
	##tween_out.tween_property(color_rect,"color:a",0,duration)
	#tween_out.tween_method(cutoff,1,0,duration)
	#await tween_out.finished
	anim.play("out")
	await anim.animation_finished
	color_rect.visible = false
	

func back_to_title() -> void:
	color_rect.visible = true
	#var tween_in := create_tween()
	##tween_in.tween_property(color_rect,"color:a",1,duration*2)
	#tween_in.tween_method(cutoff,0,1,duration*2)
	#await tween_in.finished
	anim.play("in")
	await anim.animation_finished
	var tree := get_tree()
	
	tree.change_scene_to_file("res://main.tscn")
	

	#var tween_out := create_tween()
	##tween_out.tween_property(color_rect,"color:a",0,duration*2)
	#tween_out.tween_method(cutoff,1,0,duration*2)
	#await tween_out.finished
	anim.play("out")
	await anim.animation_finished
	color_rect.visible = false



func audio_play(choice:Game.AUDIO)->void:
	match choice:
		AUDIO.MainTheme:
			$GlobalAudio/MainTheme.play()
		AUDIO.UIHold:
			$GlobalAudio/UIHold.play()
		AUDIO.UIClick:
			$GlobalAudio/UIClick.play()
		AUDIO.Chasing:
			$GlobalAudio/Chasing.play()
		AUDIO.Goodbye:
			$GlobalAudio/Goodbye.play()
		AUDIO.Regret:
			$GlobalAudio/Regret.play()

func get_volume(bus_index:int) -> float:
	var db := AudioServer.get_bus_volume_db(bus_index)
	return db_to_linear(db)

func set_volume(bus_index:int,v:float)->void:
	var db := linear_to_db(v)
	AudioServer.set_bus_volume_db(bus_index,db)
	
#func change_voice(bus:int,from_db:float,to_db:float,voice_duration:float):
	##print("DEBUG:",bus)
	#if bus == -1:
		#print("Error!!!In Game.gd: Bus Not Found:",bus)
		#return
	#print("Check:The voice of ",bus," change from ",from_db," to ",to_db)
	#var current_db = from_db
	#AudioServer.set_bus_volume_db(bus, current_db)
	#var tween := create_tween()
	#tween.tween_method(
		#func(value):
			#AudioServer.set_bus_volume_db(bus, value),
		#from_db,
		#to_db,
		#voice_duration
	#)
	#return tween
var current_bus = -1
var target_bus = -1
var target_from_db = 0.0
var target_to_db = 0.0
var target_voice_duration = 1.0

func change_voice(bus: int, from_db: float, to_db: float):
	if bus == -1:
		print("Error!!!In Game.gd: Bus Not Found:", bus)
		return
	current_bus = bus # 保存当前bus
	print("Check:The voice of ", bus, " change from ", from_db, " to ", to_db)
	# 设置初始音量
	AudioServer.set_bus_volume_db(bus, from_db)
	# 创建Tween
	var tween = create_tween()
	# 调用tween_method，动画过程中会调用update_bus_volume()
	tween.tween_method(Callable(self, "update_bus_volume"), from_db, to_db, voice_duration)
	return tween

func update_bus_volume(value):
	AudioServer.set_bus_volume_db(current_bus, value)

	
	
func complete(tween:Tween)->void: #内存回收
	if is_instance_valid(tween):
		if tween.get_parent():
			tween.get_parent().remove_child(tween)
		tween.queue_free()


#存档逻辑
func save_config()->void:
	var config := ConfigFile.new()
	
	config.set_value("audio","Master",get_volume(VOICE.Master))
	config.set_value("audio","Music",get_volume(VOICE.Music))
	config.set_value("audio","SFX",get_volume(VOICE.SFX))
	config.set_value("audio","Video",get_volume(VOICE.Video))
	
	config.set_value("general","Fullscreen",false)
	
	config.set_value("scene","map",scene)
	config.set_value("scene","entry_point",entry)
	
	config.save(CONFIG_PATH)


func load_config() -> void:
	var config := ConfigFile.new()
	config.load(CONFIG_PATH)
	
	set_volume(
		VOICE.Master,
		config.get_value("audio","Master",0.5)
	)
	
	set_volume(
		VOICE.Music,
		config.get_value("audio","Music",1)
	)
	
	set_volume(
		VOICE.SFX,
		config.get_value("audio","SFX",1)
	)
	
	set_volume(
		VOICE.Video,
		config.get_value("audio","Video",1)
	)
	
	fullscreen(config.get_value("general","Fullscreen",false))
	
	scene = config.get_value("scene","map","1")# TODO 记得改成7
	entry = config.get_value("scene","entry_point","")

func fullscreen(toggled_on: bool) -> void:
	if toggled_on:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)

#func extract_map_number(path:String) -> String:
	#var regex = RegEx.new()
	## 正则表达式： 查找 "Map" 后面直到 ".tscn" 的数字。
	##  - Map 匹配文字“Map”。
	##  - (\d+) 匹配一个或多个数字，并捕获到第一组。
	##  - \.tscn 匹配文本“.tscn”。
	#regex.compile("Map(\\d+)\\.tscn")  # 使用反斜杠转义点
	#var result = regex.search(path)
#
	#return result.get_string(1) # 获取第一组捕获的内容
		#

func _test_all_signal()->void:
	emit_signal("talk")
	emit_signal("notalk")
	emit_signal("turn")
	emit_signal("transmit")
	emit_signal("visible")
	emit_signal("end")
