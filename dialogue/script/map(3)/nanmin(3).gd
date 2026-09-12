extends npc

signal next

func end(argument:String):
	if argument == 'ending1':
		emit_signal("next")
		#print("4")
