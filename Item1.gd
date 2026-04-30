extends Area2D

onready var sound = $CollectSound

func _on_Item1_body_entered(body):
	if body.name == "player":
		sound.play()
		get_node("/root/Main").collect_item()
		body.add_score()
		yield(sound,"finished")
		queue_free()


