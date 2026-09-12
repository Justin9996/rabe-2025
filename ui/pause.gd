extends CanvasLayer

#const HINT_PATH = "res://Resources//hint.ini"

@onready var p_button:TextureButton = $PauseButton
@onready var p_panel:Panel = $PausePanel
@onready var main_menu:Control = $PausePanel/MainMenu
@onready var settings_menu:Control = $PausePanel/SettingsMenu
@onready var anim:AnimationPlayer = $AnimationPlayer
@onready var hint:RichTextLabel = $PausePanel/Hint

@export var hint_word:String
@export var player : Node2D
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hint.text = "[wave amp=20.0 freq=-2.0]"+hint_word+"[/wave]"
	self.visible=true
	p_button.visible=true
	p_panel.visible=false
	#Game.connect("fullscreen_on",self.hide_hint)
	#Game.connect("fullscreen_off",self.show_hint)
#
#func show_hint()->void:
	#hint.visible = true
#
#func hide_hint()->void:
	#hint.visible = false  

func show_button()->void:
	p_button.visible=true
	unpause()


	
func _input(event:InputEvent):
	if event is InputEventKey:
		if event.keycode ==KEY_ESCAPE and event.pressed:
			if not get_tree().paused:
				pause()
			else:
				unpause()



func pause():
	get_tree().paused = true
	p_panel.visible=true
	#settings_menu.visible=false
	anim.play("text_enter")
	#anim.play("pause_enter")

func unpause():
	#暂停按钮也在场景树中
	#anim.play("pause_close")
	anim.play("text_out")
	await anim.animation_finished
	get_tree().paused = false
	p_panel.visible = false



func back_menu():#返回标题
	get_tree().paused = false
	Dialogic.end_timeline(true)
	Game.back_to_title()


func _on_setting_pressed() -> void:
	#p_panel.visible=false
	#settings_menu.visible=true
	anim.play("pause_close")
	await anim.animation_finished
	anim.play("setting_enter")
	


func _on_back_pressed() -> void: #返回总暂停面板
	#settings_menu.visible=false
	anim.play("setting_close")
	await anim.animation_finished
	anim.play("pause_enter")
	#p_panel.visible=true



func _save() -> void:
	pass


func _on_fullscreen_toggled(toggled_on: bool) -> void:
	if toggled_on:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)


#func _on_main_vol_slider_value_changed(value: float) -> void:
	#AudioServer.set_bus_volume_linear(AudioServer.get_bus_index("Master"),value)
#
#
#func _on_music_vol_slider_2_value_changed(value: float) -> void:
	#AudioServer.set_bus_volume_linear(AudioServer.get_bus_index("Music"),value)
#
#
#func _on_sfx_vol_slider_3_value_changed(value: float) -> void:
	#AudioServer.set_bus_volume_linear(AudioServer.get_bus_index("SFX"),value)
#
#
#func _on_video_vol_slide_value_changed(value: float) -> void:
	#AudioServer.set_bus_volume_linear(AudioServer.get_bus_index("Video"),value)
#
#func get_hint(map:String,index:String)->String:
	#var config := ConfigFile.new()
	#config.load(HINT_PATH)
	#return config.get_value(map,index," ")
#
#
#
#func change_hint(map:String,index:String):
	#var tmp = "[wave amp=10.0 freq=-2.0]"+get_hint(map,index)+"[/wave]"
	#hint.text = tmp
