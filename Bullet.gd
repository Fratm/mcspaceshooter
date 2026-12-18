#extends KinematicBody2D
extends RigidBody2D
const UP = Vector2(0,-1)
const SPEED = 600
var motion = Vector2()
const GRAVITY  = 1
var playerPosition = Vector2()
var orignalPostion = Vector2()
var var2
var shotFired = false
var shotOffset = 75
func _ready():
		add_to_group("bullet")  # Lets asteroids count hits for the wave stats.
		


func setBulletPosition(playerTransform):

		# Called before the bullet is added to the tree, so set the local position.
		position = playerTransform.origin + Vector2(shotOffset, 0)  # Offset so we don't hit our own ship.
		shotFired = true # Set shot fired to tru.

#func _process(delta):
#	# Called every frame. Delta is time since last frame.
#	# Update game logic here.
#	pass

func _physics_process(_delta):
	pass

func _on_onscreen_screen_exited():
	queue_free()


func _on_Bullet_body_entered(_body):

	queue_free()
	pass # replace with function body
