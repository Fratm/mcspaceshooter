extends Node2D

var nextwave = preload("res://NextWave.tscn")
var playfield = preload("res://PlayField.tscn")
var player = preload("res://Player.tscn")
var introScreen = preload("res://IntroScreen.tscn")
var gameover = preload("res://gameover.tscn")
var shipExplosion = preload("res://ExplosionScene.tscn")
#var overlay = preload ("res://overlay.tscn")
var roid = preload("res://Asteroid.tscn") 
var playStart = Vector2(68,200)
var currentWave = 0
var roidCount = 0
var offsetLoc = 150
var gameRunning = false
var paused = false
var bgimage = "res://assets/backgrounds/SpaceBG.png"
var score = 0
var shields = 100
var debug = true
var bonusSpawned = false
var phasebombfired = false
var phaseBombsAvailable = 2

# Per-wave stats, shown on the between-wave screen (NextWave.tscn).
var waveShots = 0        # Bullets fired by the player
var waveHits = 0         # Bullets that hit an asteroid
var waveDestroyed = 0    # Asteroids destroyed
var waveEscaped = 0      # Asteroids that got past the left edge
var waveShieldHits = 0   # Times an asteroid hit the player
var waveStartScore = 0   # Score when the wave began

func resetWaveStats():
	waveShots = 0
	waveHits = 0
	waveDestroyed = 0
	waveEscaped = 0
	waveShieldHits = 0
	waveStartScore = score

#Display Title Screen
func _ready():
	var myIntro = introScreen.instantiate()
	add_child(myIntro)

func newGame():
	currentWave = 0
	phaseBombsAvailable = 2
	phasebombfired = false
	shields = 100
	score = 0
	waveStart()
	gameRunning = true

## Start the next wave.
func waveStart():
	currentWave += 1
	roidCount = currentWave * 3 
	var myPlayField = playfield.instantiate()
	
	var myPlayer = player.instantiate()
	myPlayField.set_name("pf")
	myPlayer.set_name("player")
	add_child(myPlayField)
	#add_child(myOverlay)
	$pf.add_child(myPlayer)
	resetWaveStats()
	spawnRoid()
	
	gameRunning = true
	#$Music.playing = true
	
# Random roid spawn
func spawnRoid():
	
	for i in range(roidCount):
		var myRoid = roid.instantiate()
		randomize()
		var x = randf_range(1500,  1800)
		var y = randf_range (100, 980) 
		var vel = randf_range(100, 350)
		#myRoid.linear_velocity(Vector2(0,vel))
		myRoid.position = Vector2(x,y)
		myRoid.linear_velocity = Vector2(int(-vel),0)
		$pf.add_child(myRoid)
		

# How many asteroids are really still in play. Counting the actual nodes means
# the wave can't get stuck waiting for an asteroid that has already gone.
func countLiveRoids():
	var n = 0
	for r in get_tree().get_nodes_in_group("asteroids"):
		if not r.is_queued_for_deletion():
			n += 1
	return n

func _process(_delta):
	if gameRunning:
		roidCount = countLiveRoids()
	## If wave ends, pop up a stats page..
	if gameRunning && roidCount <= 0:
		gameRunning = false
		var next = nextwave.instantiate()
		var playership = get_tree().get_root().find_child("player", true, false)
		playership.reHomeShip(112.5,522.7)
		add_child(next)
		await next.tree_exited
		currentWave += 1
		roidCount = currentWave * 3 
		resetWaveStats()
		gameRunning = true
		spawnRoid()
	
	## If shields are at zero.. Game over..
	if shields <= 0 && gameRunning == true:
		var playership = get_tree().get_root().find_child("player", true, false)
		gameRunning = false
		playership.queue_free()
		var myEndScene = shipExplosion.instantiate()
		add_child(myEndScene)
		await myEndScene.tree_exited
		$pf.queue_free()
		var gover=gameover.instantiate()
		self.add_child(gover)
