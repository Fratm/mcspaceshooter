extends Node2D

# One-shot particle explosion for asteroids (AsteroidExplosion.tscn).
#
# big = true  : the asteroid was destroyed -> flash, shockwave, fireball,
#               sparks, rock debris and smoke.
# big = false : a hit that only cracked the asteroid -> sparks and a few chips.
#
# The effect lives on its own (it is added to the play field, not to the
# asteroid), so the asteroid can be removed the moment it dies and bullets
# fly straight through the explosion. Set big and velocity before add_child().

var big = true
var velocity = Vector2.ZERO   # The cloud drifts along with the asteroid that blew up.

const DRIFT_DAMPING = 1.5     # How quickly that drift slows down (per second).

func _ready():
	if big:
		$Sound.pitch_scale = randf_range(0.9, 1.1)
		_pop($Flash, 2.6, 0.18)
		_pop($Shockwave, 1.6, 0.4)
	else:
		# Small hit: no smoke, shockwave or big fireball, fewer bits.
		$Smoke.queue_free()
		$Shockwave.queue_free()
		$Fireball.amount_ratio = 0.2
		$Debris.amount_ratio = 0.35
		$Sparks.amount_ratio = 0.5
		$Sound.volume_db -= 4.0
		$Sound.pitch_scale = randf_range(1.3, 1.5)
		_pop($Flash, 1.4, 0.12)

	for p in [$Smoke, $Debris, $Fireball, $Sparks]:
		if is_instance_valid(p) and not p.is_queued_for_deletion():
			p.restart()  # one_shot emitters: fire once now.
	$Sound.play()

	# Remove the node once every particle and the sound are done.
	await get_tree().create_timer(1.8).timeout
	queue_free()

func _process(delta):
	position += velocity * delta
	velocity = velocity.move_toward(Vector2.ZERO, velocity.length() * DRIFT_DAMPING * delta)

# Grow a sprite from nothing to end_scale while fading it out.
func _pop(sprite, end_scale, duration):
	sprite.show()
	sprite.scale = Vector2.ONE * end_scale * 0.15
	var tw = create_tween().set_parallel(true)
	tw.tween_property(sprite, "scale", Vector2.ONE * end_scale, duration).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_CUBIC)
	tw.tween_property(sprite, "modulate:a", 0.0, duration).set_ease(Tween.EASE_IN)
