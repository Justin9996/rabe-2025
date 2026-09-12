extends CanvasLayer

@onready var color_rect: ColorRect = $ColorRect
@onready var button: MyButton = $Start
@onready var word: RichTextLabel = $RichTextLabel

@export_file("*.tscn") var path
@export var entry:String

func _ready() -> void:
	Game.connect("end",start)
	button.connect("pressed",retry)
	color_rect.visible = false
	button.visible = false
	word.visible = false
	
	color_rect.color.a=0
	button.modulate.a=0
	word.modulate.a=0


func start() -> void:
	self.visible = true
	color_rect.visible = true
	button.visible = true
	word.visible = true
	var tween := create_tween()

	tween.tween_property(color_rect, "color:a", 1.0, 2.0).set_delay(1.0)
	await tween.finished

	var tween3 := create_tween()
	tween3.tween_property(word, "modulate:a", 1, 0.5)
	await tween3.finished
	
	var tween2 := create_tween()
	tween2.tween_property(button, "modulate:a", 1, 1).set_delay(1.0)
	await tween2.finished

func retry():
	Game.change_scene("res://Maps/Map7.tscn","StartPoint")
	
