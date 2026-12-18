extends RigidBody2D

# class member variables go here, for example:
# var a = 2
# var b = "textvar"
var spawned = false   # True if this is the one bonus allowed on screen.
var shieldBonus = 15

func _ready():
	if get_node("../../").bonusSpawned:
		queue_free()
		return
	else:
		get_node("../../").bonusSpawned = true
		spawned = true

# However this bonus goes away (picked up, off screen, end of game), let a new
# one spawn. Only the bonus that claimed the slot may release it.
func _exit_tree():
	var mainNode = get_node_or_null("../../")
	if spawned and mainNode:
		mainNode.bonusSpawned = false

func _process(_delta):
	$Sprite2D.rotation +=1
	# If the bonus leaves the screen any way other than the left wall, remove it
	# too; otherwise it lives forever and no new bonus can ever spawn.
	if not Rect2(-300, -300, 1920 + 600, 1080 + 600).has_point(global_position):
		queue_free()
	
# Called before the bonus is added to the tree, with the asteroid's position
# in the shared parent (the play field).
func setBonusPosition(bonusPosition):
	position = bonusPosition


func _on_bonusItem_body_entered( body ):
	var test = [body]
	var playership = get_tree().get_root().find_child("player", true, false)
	var borderNode = get_tree().get_root().find_child("pf", true, false)
	# Test if player hit the bonus item.
	if playership == test[0]:
		playership.deployShields()
		var shieldLevels = get_node("../../").shields
		print ("Shields currently at :" +str (shieldLevels) )
		if shieldLevels <= (100-shieldBonus) :
			get_node("../../").shields += 15
		else:
			get_node("../../").shields = 100
		get_node("../../").bonusSpawned = false
		queue_free()
		
	if borderNode.get_node("borders").get_node("LeftWall") == test[0] :
		get_node("../../").bonusSpawned = false
		queue_free()
		
