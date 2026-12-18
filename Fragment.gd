extends RigidBody2D

# class member variables go here, for example:
# var a = 2
# var b = "textvar"
var fbombLaunched
var shotOffset = 10
var myPosition

func _ready():
	setFbombLocation()
	randomize()
	var yvel = randf_range(-1500, 1000)
	var xvel = randf_range(-1500, 1000)
	
	linear_velocity.y = int(yvel)
	linear_velocity.x = int(xvel)


func _on_Timer_timeout():
	queue_free()
	pass # replace with function body
	
	# THis is not working the way I would expect it.. 
func setFbombLocation():
	var playership = get_tree().get_root().find_child("player", true, false)
	var playerPos = (playership.get_global_transform())  # Get the players ship position.
	global_position = playerPos.origin + Vector2(0, -500)
	
