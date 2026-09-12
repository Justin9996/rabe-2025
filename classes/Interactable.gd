class_name Interactable
extends Area2D

#signal interacted

func _init() -> void:
	collision_layer =0
	collision_mask=0
	set_collision_mask_value(1, true)
	set_collision_mask_value(3, true)
	if not body_entered.is_connected(_on_body_entered):
		body_entered.connect(_on_body_entered)
	if not body_exited.is_connected(_on_body_exited):
		body_exited.connect(_on_body_exited)



func interact() -> void:
	print("[Interact] %s" % name)#调试信息
	#interacted.emit()

func _on_body_entered(player:Player) -> void:
	player.interacting_with = self

func _on_body_exited(player:Player) -> void:
	player.interacting_with = null


#func _on_body_entered(player) -> void:
	#if player == Player or player == CharacterBody2D:
		#player.interacting_with = self
	#else:
		#return
		##print("ERROR:In Interactable, Character Type Error:",typeof(player))
#
#func _on_body_exited(player) -> void:
	#if player == Player or player == CharacterBody2D:
		#player.interacting_with = null
	#else:
		#return
		##print("ERROR:In Interactable, Character Type Error:",typeof(player))
