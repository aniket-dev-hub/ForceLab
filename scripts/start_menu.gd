extends Control

@onready var playButton = $CenterContainer/VBoxContainer/playButton
@onready var quitButton = $CenterContainer/VBoxContainer/quitButton

# Called when the node enters the scene tree for the first time.
func _ready():
	playButton.pressed.connect(onPlayPressed)
	quitButton.pressed.connect(onQuitPressed)
	
	if OS.has_feature("web"):
		quitButton.visible = false

func onPlayPressed():
	get_tree().change_scene_to_file("res://scenes/main.tscn")
	
func onQuitPressed():
	get_tree().quit()
