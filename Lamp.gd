extends Area2D

var player_near = false

onready var dialog = $"../CanvasLayer/dialog"
onready var press_e = $PressE


var full_text = ""
var typing_speed = 0.03
var is_typing = false

var dialog_lines = [
	"This light... is weird",
	"I feel something...",
	"I should look around"
]

var dialog_index = 0

func _process(delta):
	press_e.visible = player_near

	if player_near and Input.is_action_just_pressed("interact") and !is_typing:
		start_dialog()

func start_dialog():
	if dialog_index < dialog_lines.size():
		type_text(dialog_lines[dialog_index])
		
		# بدء المهمة عند آخر جملة
		if dialog_index == dialog_lines.size() - 1:
			get_node("/root/Main").quest_started = true
		
		dialog_index += 1
	else:
		type_text("Nothing new here...")

func type_text(text):
	full_text = text
	dialog.text = ""
	dialog.visible = true
	is_typing = true

	for i in range(full_text.length()):
		dialog.text += full_text[i]
		yield(get_tree().create_timer(typing_speed), "timeout")

	is_typing = false

func _on_Lamp_body_entered(body):
	if body.name == "player":
		player_near = true

func _on_Lamp_body_exited(body):
	if body.name == "player":
		player_near = false
		press_e.visible = false
		dialog.visible = false
