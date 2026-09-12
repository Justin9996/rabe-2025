class_name Lamp
extends Interactable

var flag : bool = false

#signal play_video(name:String)

func _ready() -> void:
	$PointLight2D.visible =false
	$PointLight2D2.visible = false

func interact()->void:
	super()
	flag = !flag
	$PointLight2D.visible = flag
	$PointLight2D2.visible = flag
