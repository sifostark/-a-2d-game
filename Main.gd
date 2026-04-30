extends Node2D

var quest_started = false
var collected = 0

onready var music_player = $MusicPlayer
onready var songs_list = $MusicUI/Control/songsList
onready var quest_label = $QuestLabel

var songs = {
	"Song 1": preload("res://music/Löded Diper - Explöded Diper.ogg"),
	"Song 2": preload("res://music/Li D3it Rabi Ykhaliha .ogg")
}

func _ready():
	quest_label.visible = false
	
	# قائمة الأغاني
	for song_name in songs.keys():
		songs_list.add_item(song_name)

	songs_list.connect("item_selected", self, "_on_song_selected")

func _on_song_selected(index):
	var song_name = songs_list.get_item_text(index)
	music_player.stream = songs[song_name]
	music_player.play()

func _process(delta):
	if quest_started and collected < 3:
		quest_label.visible = true
		quest_label.text = "🎯 Collected: " + str(collected) + " / 3"

func collect_item():
	collected += 1
	
	# تحديث مباشر
	quest_label.text = "🎯 Collected: " + str(collected) + " / 3"
	
	if collected >= 3:
		finish_quest()

func finish_quest():
	quest_label.text = "🎉 Well done you finished!"
