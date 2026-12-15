
extends Node2D

const OBSTACLE_EXE := "res://Assets/Obstacle.exe"

const WORLD_EXE := "C:/Users/elish/OneDrive - Champlain Regional College/GAME PRO 2/ASSIGN/New_Assignment-2/assignment-2/my_world.console.exe"

@onready var obstacle_play_button: Button = $Games/ScrollContainer/GameList/Obstacle/ContentRow/MarginContainer/VBoxContainer/Button

@onready var world_play_button: Button = $Games/ScrollContainer/GameList/World/ContentRow/MarginContainer/VBoxContainer/Button

@onready var button_sound: AudioStreamPlayer2D = $ExitButton/AudioStreamPlayer2D


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS

	obstacle_play_button.pressed.connect(_on_obstacle_play_pressed)
	world_play_button.pressed.connect(_on_world_play_pressed)


func play_button_sound() -> void:
	if button_sound:
		button_sound.stop()
		button_sound.play()


func _on_exit_button_pressed() -> void:
	play_button_sound()

	if button_sound and button_sound.playing:
		await button_sound.finished

	get_tree().quit()


func _on_hide_and_get_out_pressed() -> void:
	play_button_sound()


func _on_obstacle_play_pressed() -> void:
	play_button_sound()
	await launch_game(OBSTACLE_EXE, "Obstacle")


func _on_world_play_pressed() -> void:
	play_button_sound()
	await launch_game(WORLD_EXE, "World")



func launch_game(exe_path: String, game_name: String) -> void:
	var full_path := exe_path

	if exe_path.begins_with("res://"):
		full_path = ProjectSettings.globalize_path(exe_path)

	print("Launching: ", game_name)
	print("Executable path: ", full_path)

	if not FileAccess.file_exists(full_path):
		push_error("Executable NOT FOUND: " + full_path)
		return

	var powershell := "Start-Process -FilePath '" + full_path.replace("'", "''") + "'"

	var process_id := OS.create_process(
		"powershell.exe",
		["-NoProfile", "-Command", powershell],
		false
	)

	if process_id == -1:
		push_error("Could not launch " + game_name)
		return

	print(game_name + " launch requested.")
