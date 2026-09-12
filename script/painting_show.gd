extends CanvasLayer

@export_file("*.tscn") var next_scene:String
@export var entry_point: String
@export var relate_signal : String

@onready var button = $SettingsMenu/Button
@onready var anim = $AnimationPlayer
@onready var audio = $"../Page"

func _ready() -> void:
	self.visible = false
	button.connect("pressed", self._on_button_pressed)
	
func show_paint()->void:
	Game.emit_signal("talk")
	self.visible = true
	audio.play()
	anim.play("photo_in")

func _on_finished() -> void:
	anim.play("photo_out")
	await anim.animation_finished
	

	Game.emit_signal("notalk")
	self.visible = false
	
	if(next_scene.is_empty()):
		if(relate_signal.is_empty()):
			return
		Game.emit_signal(relate_signal)
	else:
		Game.change_scene(next_scene,entry_point)


func _on_button_pressed() -> void:
	_on_finished()
