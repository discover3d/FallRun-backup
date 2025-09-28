class_name StartScreen extends Control

@export_file("*.tscn") var start_level = "" ## The level from which the game starts when starting a new game.

var user_prefs: UserPrefs

@onready var newgame_button: Button = %NewGame
@onready var quit_button: Button = %Quit
@onready var MyInfo: Label = %MyInfo

func _ready() -> void:
	user_prefs = UserPrefs.load_or_create()
	TranslationServer.set_locale(user_prefs.language)
	quit_button.visible = OS.get_name() != "Web"



func _on_new_game_button_up() -> void:
	DataManager.reset_file_data()
	SceneManager.swap_scenes(start_level, get_tree().root, self, Const.TRANSITION.FADE_TO_WHITE)

func _on_quit_button_up() -> void:
	get_tree().quit()
