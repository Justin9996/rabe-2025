extends Teleporter


func interact()->void:
	sprite.speed_scale=1.0
	sprite.play("opendoor")
	var child_node1 = get_node("../Player")
	var child_node2 = get_node("../Nanmin")
	if(Door == InteractDoor.in_door):
		if (child_node1 != null):
			get_node("../Player").in_door()
		if (child_node2 != null):
			get_node("../Nanmin").in_door()
		
	elif(Door == InteractDoor.out_door):
		if (child_node1 != null):
			get_node("../Player").out_door()
		if (child_node2 != null):
			get_node("../Nanmin").out_door()
	$Door.play()
	await $Door.finished
	Game.emit_signal("talk")
	$Text.visible = true
	$Text.direct_start()
