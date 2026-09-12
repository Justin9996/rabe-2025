#extends CanvasLayer
extends ParallaxBackground

@export var scroll_speed : Vector2 = Vector2(5, 0)  # 每秒滚动速度


func _process(delta):

	#para.offset += scroll_speed * delta
	self.scroll_base_offset += scroll_speed * delta
