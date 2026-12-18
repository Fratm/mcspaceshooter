extends Path2D
@onready var ufofollow = get_node("follow")

# class member variables go here, for example:
# var a = 2
# var b = "textvar"

func _ready():
	# Called every time the node is added to the scene.
	# Initialization here
	pass

#func _process(delta):
func _process(delta):
	ufofollow.progress += 150 * delta
