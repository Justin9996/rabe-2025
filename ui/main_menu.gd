extends Control

@onready var anim:AnimationPlayer = $AnimationPlayer
@onready var special: MyButton = $CreditsMenu/Special

#@onready var master_slider: HSlider = $SettingsMenu/SettingsMenu/main_vol_slider
#@onready var music_slider: HSlider = $SettingsMenu/SettingsMenu/music_vol_slider2
#@onready var sfx_slider: HSlider = $SettingsMenu/SettingsMenu/sfx_vol_slider3


enum PANEL{
	Main=0,
	Settting=1,
	Credit=2
}
var panel:PANEL = PANEL.Main
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	special.connect("pressed",special_enter)
	#var config = ConfigFile.new()
	#$MainMenu/MainButtons.visible = true
	#$MainMenu/MainBack.visible = true
	#$CreditsMenu/CreditsBack.visible = false
	#$CreditsMenu/CreditsMenu.visible = false
	#$CreditsMenu/CreditsMenu/Node/Label4.visible = false
	#$CreditsMenu/CreditsMenu/Node/NinePatchRect.visible = false
	#$SettingsMenu/SettingBack.visible = false
	#$SettingsMenu/SettingsMenu.visible = false
	#$SettingsMenu/SettingsMenu/Node/NinePatchRect.visible = false
	#$SettingsMenu/SettingsMenu/Node/Label4.visible = false
	
	#信号连接:全屏
	$SettingsMenu/SettingsMenu/fullscreen.toggled.connect(func(toggle_on:bool):
		Game.fullscreen(toggle_on)
		Game.save_config()
	)

func special_enter()->void:
	Game.change_scene("uid://qbx0dg7tlym1","LE")

func _on_start_pressed() -> void:
	
	Game.change_scene("uid://d876fm3rru1p","LEntry")
	# TODO 记得修改这里


func _on_continue_pressed() -> void:
	Game.change_scene(Game.scene,Game.entry)
	#get_tree().change_scene_to_file(str("res://maps//Map",Game.level,".tscn"))


func _on_credits_pressed() -> void:
	panel= PANEL.Credit
	anim.play("main_close")
	await anim.animation_finished
	anim.play("credits_enter")
	#$MainMenu/MainButtons.visible = false
	#$MainMenu/MainBack.visible = false
	#$CreditsMenu/CreditsBack.visible = true
	#$CreditsMenu/CreditsMenu.visible = true
	#$CreditsMenu/CreditsMenu/Node/Label4.visible = true
	#$CreditsMenu/CreditsMenu/Node/NinePatchRect.visible = true


func _on_quit_pressed() -> void:
	await get_tree().create_timer(0.5).timeout
	get_tree().quit()

func _on_back_pressed() -> void:
	if(panel==PANEL.Settting):
		anim.play("close_Setting")
		await anim.animation_finished
		anim.play("main_enter")
	if(panel==PANEL.Credit):
		anim.play("credits_close")
		await anim.animation_finished
		anim.play("main_enter")
	#$MainMenu/MainButtons.visible = true
	#$MainMenu/MainBack.visible = true
	#$CreditsMenu/CreditsBack.visible = false
	#$CreditsMenu/CreditsMenu.visible = false
	#$CreditsMenu/CreditsMenu/Node/Label4.visible = false
	#$CreditsMenu/CreditsMenu/Node/NinePatchRect.visible = false
	#$SettingsMenu/SettingBack.visible = false
	#$SettingsMenu/SettingsMenu.visible = false
	#$SettingsMenu/SettingsMenu/Node/NinePatchRect.visible = false
	#$SettingsMenu/SettingsMenu/Node/Label4.visible = false

func _on_setting_pressed() -> void:
	panel = PANEL.Settting
	anim.play("main_close")
	await anim.animation_finished
	anim.play("open_Setting")
	#$MainMenu/MainButtons.visible = false
	#$MainMenu/MainBack.visible = false
	#$SettingsMenu/SettingBack.visible = true
	#$SettingsMenu/SettingsMenu.visible = true
	#$SettingsMenu/SettingsMenu/Node/NinePatchRect.visible = true
	#$SettingsMenu/SettingsMenu/Node/Label4.visible = true

#func _on_main_vol_slider_value_changed(value: float) -> void:
	#AudioServer.set_bus_volume_linear(AudioServer.get_bus_index("Master"),value)
#
#func _on_music_vol_slider_2_value_changed(value: float) -> void:
	#AudioServer.set_bus_volume_linear(AudioServer.get_bus_index("Music"),value)
#
#func _on_sfx_vol_slider_3_value_changed(value: float) -> void:
	#AudioServer.set_bus_volume_linear(AudioServer.get_bus_index("SFX"),value)
#
#func _on_video_vol_slide_value_changed(value: float) -> void:
	#AudioServer.set_bus_volume_linear(AudioServer.get_bus_index("Video"),value)
	
	
func _on_fullscreen(toggled_on: bool) -> void:
	if toggled_on:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
	Game.save_config()
