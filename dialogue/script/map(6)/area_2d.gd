extends Area2D
signal walk

func _init() -> void:
	collision_layer =0
	collision_mask=0
	set_collision_mask_value(1, true)
	set_collision_mask_value(3, true)
	

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	Dialogic.signal_event.connect(timeline_signal)
	self.visible = false
	
 
func _on_body_entered(body: PhysicsBody2D) -> void:
	if body != null:
		if body.name == "Player":
			body_entered.disconnect(_on_body_entered)
			inter()
		else:
			# 这里可以添加当进入物体不是Player时的处理逻辑，比如输出提示信息
			print("进入的物体不是Player类型")
	else:
		print("进入的物体为空")

func inter() -> void:
	set_collision_mask_value(1, false)
	Dialogic.start_timeline("matou1")
	Game.emit_signal("turn","left")


func timeline_signal(argument:String):
	if argument == 'talking':
		Game.emit_signal("talk")
	if argument == 'ending1':
		Game.emit_signal("turn","left")
		emit_signal("walk")
