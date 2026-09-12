class_name MyButton
extends BaseButton

#@export var ui_click_sound: AudioStream
#@export var ui_hold_sound: AudioStream

func _ready():
	# 连接信号
	connect("mouse_entered", _on_mouse_entered)  # 连接鼠标进入信号
	connect("mouse_exited", _on_mouse_exited)  # 连接鼠标退出信号
	connect("pressed", _on_pressed)  # 连接按钮点击信号

func _on_mouse_entered():
	Game.audio_play(Game.AUDIO.UIHold)

func _on_mouse_exited():
	pass

func _on_pressed():
	Game.audio_play(Game.AUDIO.UIClick)
