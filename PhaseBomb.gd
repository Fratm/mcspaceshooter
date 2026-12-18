extends RigidBody2D

# class member variables go here, for example:
# var a = 2
# var b = "textvar"

var myscale = Vector2(1,1)
var shotOffset = 80
var playerPosition = Vector2()
var orignalPostion = Vector2()
var mainNode

func _ready():
	# If we have no bombs to launch, just die.
	mainNode = get_tree().get_root().find_child("Main", true, false)
	if mainNode.phaseBombsAvailable < 1:
		mainNode.phasebombfired = false
		queue_free()
		return
	# Decrease the available bombs.
	mainNode.phaseBombsAvailable -=1 

func setPosition(playerTransform):
	# Called before the bomb is added to the tree, so set the local position.
	position = playerTransform.origin + Vector2(shotOffset, 0)  # Offset so we don't hit our own ship.

func _physics_process(_delta):
	if myscale.x < 4:
		myscale.x += .1
		myscale.y += .1
		# Godot 4 physics resets the scale of a RigidBody2D, so scale its children instead.
		$Sprite2D.scale = myscale
		$CollisionShape2D.scale = myscale
	else:
		mainNode.phasebombfired = false
		queue_free()
