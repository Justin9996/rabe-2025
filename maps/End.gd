extends Interactable

@export_file("*.tscn") var path:String
@export var entry_point: String

func _on_body_entered(player:Player) -> void:
	$Text.visible = true
	$Text.direct_start()
