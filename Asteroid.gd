extends RigidBody2D
var bonusItem = preload("res://bonusItem.tscn")
var ufo = preload("res://UFO.tscn")
var explosionEffect = preload("res://AsteroidExplosion.tscn")

# class member variables go here, for example:
# var a = 2
# var b = "textvar"
var myLife = 100
var hitCount = 0
var hitprocess = false

# Anything this far outside the 1920x1080 screen has escaped, whichever way it
# went (fast asteroids can tunnel through the thin border walls, or get
# squeezed through them by the player's ship).
const PLAY_AREA = Rect2(-300, -300, 1920 + 600, 1080 + 600)

func _ready():
	add_to_group("asteroids")  # Main counts this group to know when a wave is over.
	continuous_cd = RigidBody2D.CCD_MODE_CAST_RAY  # Makes tunneling through walls much less likely.
	$Sprite2D.play("0")

func _physics_process(_delta):
	if not PLAY_AREA.has_point(global_position):
		escapeScreen()

# The asteroid got away: remove it without scoring.
func escapeScreen():
	if is_queued_for_deletion():
		return
	get_node("../../").waveEscaped += 1
	queue_free()
	
#Debug Fnction DELETE ME
func _input(event):
	if event is InputEventKey:
		if  event.pressed and event.keycode == KEY_B:
			spawnBonus()
		elif event.pressed and event.keycode == KEY_N:
			spawnUFO()
		elif event.pressed and event.keycode == KEY_H:
			var playership = get_tree().get_root().find_child("player", true, false)
			playership.reHomeShip(112.5,522.7)


func setRoidPosition(roidPosition):
	position = roidPosition
	linear_velocity = Vector2(500,0)
	
func _on_Asteroid_body_entered( body ):
	# Lets get the node id of what we hit.
	# In Godot 4 use the body passed by the signal instead of get_colliding_bodies().
	var test = [body]

	# Already destroyed this frame (queue_free happens at the end of the frame).
	if is_queued_for_deletion():
		return

	# Count bullet hits for the wave stats.
	if body.is_in_group("bullet"):
		get_node("../../").waveHits += 1
	
	# If we are already processing a hit on this roid, lets return, to prevent race conditions
	if hitprocess:
		return
		
	# Let us tell everyone we are already processing a hit.
	hitprocess = true  # Set this flag so we can't double tap during animations.
	
	# Find the border walls.
	var borderNode = get_tree().get_root().find_child("pf", true, false)
	
	# Find the player
	var playership = get_tree().get_root().find_child("player", true, false)
	
	if playership == test[0]:
		playership.deployShields()
		apply_impulse(Vector2(500,90))  # Godot 4: apply_impulse(impulse, position)
		get_node("../../").shields -= 25
		get_node("../../").waveShieldHits += 1
		
		
		
	
	# If Asteroid hits any boundry except far left, then bounce.
	if borderNode.get_node("borders").get_node("Rightwall") == test[0]  or \
	   borderNode.get_node("borders").get_node("Top") == test[0] or\
	   borderNode.get_node("borders").get_node("Bottom") == test[0]:
		hitprocess = false
		return
	
	# If we hit the far left, then despawn, don't increment score.
	if borderNode.get_node("borders").get_node("LeftWall") == test[0] :
		hitprocess = false
		escapeScreen()
		return

	hitCount += 1   #Count a hit..
	myLife -= 34   # Take some life away.
	
	#If this kills the asteroid, then we will decrease counter, and de-spawn the roid.
	if (myLife <= 0) :
		get_node("../../").waveDestroyed += 1

		# Big explosion, then remove the asteroid right away so bullets
		# fly straight through the explosion. (hitprocess stays true.)
		spawnExplosion(position, true)
		queue_free()
		return
	else:
		# Chip a piece off: small burst where we were hit, and show the
		# next (smaller) asteroid sprite.
		var hitPos = position
		if body.is_in_group("bullet"):
			hitPos = body.position
		spawnExplosion(hitPos, false)
		$Sprite2D.play(str(hitCount))

		var currentScore = get_node("../../").score
		var newScore = str(currentScore + 10)
		get_node("../../").score = int (newScore)
		# Did we spawn a prize??
		randomize()
		var prizeChance = int ( randf_range(100 , 1000) )
		if prizeChance > 800 && prizeChance < 825:
			#Spawn the bonusItem
			spawnBonus()
		
	hitprocess = false


func spawnBonus():
	# Drop the bonus where this asteroid is. Both share the same parent (the play field).
	var myBonus = bonusItem.instantiate()
	myBonus.setBonusPosition(position)
	myBonus.add_collision_exception_with(self)  # Don't let the bonus and this roid shove each other apart.
	get_parent().add_child.call_deferred(myBonus)  # Can't add physics bodies inside a physics callback.

# big = true when the asteroid is destroyed, false for a hit that only cracks it.
func spawnExplosion(atPosition, big):
	var boom = explosionEffect.instantiate()
	boom.big = big
	boom.position = atPosition
	boom.velocity = linear_velocity * (0.6 if big else 1.0)
	get_parent().add_child.call_deferred(boom)  # We're inside a physics callback.

func spawnUFO():
	var myUFO = ufo.instantiate()
	get_parent().add_child(myUFO)
