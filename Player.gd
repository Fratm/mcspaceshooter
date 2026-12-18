extends CharacterBody2D

var bullet = preload("res://Bullet.tscn")  # Loads up the bullet object
var fbomb = preload("res://PhaseBomb.tscn") # Load fuzzy bomb
const UP = Vector2(0,-1)
const GRAVITY =0
const SPEED = 600
var motion = Vector2()
var anim = "idle"
var doubleJump = false
var damaged = false
var ishooting = false
var myShot
var playerPos = Vector2()
var screensize = Vector2()
var shake_amount = 0
func _ready():
	# Called every time the node is added to the scene.
	# Initialization here
	screensize = get_viewport_rect().size.y

func selfDestruct():
	$Sprite2D.play("explosion")
	print ("Self Destruct!")
	await $Sprite2D.animation_finished
	print ("Destruction Sequence Completed!")
	return



func reHomeShip(newlocx,newlocy):
	global_position = Vector2(newlocx,newlocy)
	return

func deployShields():
	$Sprite2D.play("shield")
	$shieldHit.play()
	await $Sprite2D.animation_finished
	$Sprite2D.play("default")
	$shieldHit.stop()
	
func _physics_process(delta):
	
	var isPlaying = get_node("../../").gameRunning
	if !isPlaying:
		return
	
	
	playerPos = (self.get_global_transform())
	motion.y += GRAVITY
# Let's deal with Up Down movement
	if Input.is_action_pressed("ui_up") && playerPos.origin.y > 45:
		#$playerSprite.flip_h = false
		#$playerSprite.transform.get_rotation()
		motion.y = -SPEED
	elif Input.is_action_pressed("ui_down") && playerPos.origin.y < 1080:
		#$playerSprite.flip_h = true
		motion.y = SPEED
	else:
		motion.y = 0
		anim = "idle"
# Right and left movement.
	if Input.is_action_pressed("ui_right") && playerPos.origin.x < 1800:
		motion.x = SPEED
	elif Input.is_action_pressed("ui_left") && playerPos.origin.x > 68:
		motion.x = -SPEED
	else:
		motion.x =0
		anim = "idle"
	
	if (Input.is_action_just_released("ui_select") && ishooting):
		ishooting = false
		
	
	if (Input.is_action_pressed("ui_select") && !ishooting):
		ishooting = true
		myShot = bullet.instantiate()
		myShot.setBulletPosition(playerPos)
		get_parent().add_child(myShot)
		get_node("../../").waveShots += 1
		$sound.play()
		
		
		
	set_velocity(motion)
	set_up_direction(UP)
	move_and_slide()
	motion = velocity
	var lastMotion = motion.y

func _input(event):
	#Launch fbomb here!
		if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_F && get_node("../../").phasebombfired == false:
			playerPos = (self.get_global_transform())
			get_node("../../").phasebombfired = true
			var myfbomb = fbomb.instantiate()
			myfbomb.setPosition(playerPos)
			get_parent().add_child(myfbomb)
	
