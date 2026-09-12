extends Teleporter

func start_load()->void:
	pass

func interact()->void:
	sprite.speed_scale=0.6
	sprite.play("opendoor")
	$Door.play()

func interact2()->void:
	sprite.play("moren")
	$Door.play()
