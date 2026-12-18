extends Node2D

# class member variables go here, for example:
# var a = 2
# var b = "textvar"

func _ready():
	# Called when the node is added to the scene for the first time.
	# Initialization here
	pass

#func _process(delta):
#	# Called every frame. Delta is time since last frame.
#	# Update game logic here.
#	pass

func _on_Back_pressed():
	# Go back through Main, not straight to IntroScreen: the title screen needs
	# Main as its parent to start a game (Main shows the title screen itself).
	get_tree().change_scene_to_file("res://Main.tscn")
	pass

