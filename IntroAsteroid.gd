extends RigidBody2D

# Title-screen (attract mode) asteroid.
# The asteroids bounce around the screen borders forever. Godot 4's physics
# solver loses a little energy on every bounce, so without this they slowly
# settle at the bottom of the screen. Keep each one between its starting speed
# and 1.5x that (collisions between asteroids can otherwise speed them up a lot).

var minSpeed = 0.0
var maxSpeed = 0.0

func _ready():
	minSpeed = linear_velocity.length()
	maxSpeed = minSpeed * 1.5

func _integrate_forces(state):
	var v = state.linear_velocity
	if v.length() < minSpeed:
		if v.length() < 1.0:
			v = Vector2.RIGHT.rotated(randf() * TAU)  # Stopped dead: pick a random direction.
		state.linear_velocity = v.normalized() * minSpeed
	elif v.length() > maxSpeed:
		state.linear_velocity = v.normalized() * maxSpeed
