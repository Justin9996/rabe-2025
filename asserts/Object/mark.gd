extends Node2D

@onready var sprite = $Sprite2D

func _ready():
	testing()

func testing():
	var tween = sprite.create_tween().set_loops()
	
	tween.tween_property(sprite,"position",sprite.position + Vector2(0,20),0.5)
	tween.tween_property(sprite,"position",sprite.position - Vector2(0,20),0.5)
	#tween.tween_interval(0.2)
	#tween.loop_finished.connect(each_loop)

#func each_loop(count):
	#print(count)
	#sprite.queue_free()
