extends Node2D

# Between-wave screen: shows stats for the wave that just ended.
# The stats are kept on the Main node (our parent).

func _ready():
	var borderNode = get_tree().get_root().find_child("pf", true, false)
	borderNode.hide()
	showStats()

func showStats():
	var main = get_parent()
	var accuracy = 0
	if main.waveShots > 0:
		accuracy = int(round(100.0 * min(main.waveHits, main.waveShots) / main.waveShots))

	$LabelWave.text = "Wave " + str(main.currentWave) + " Complete"
	$LabelWave2.text = "Destroyed : " + str(main.waveDestroyed) + "    Escaped : " + str(main.waveEscaped)
	$LabelWave3.text = "Shots : " + str(main.waveShots) + "    Hits : " + str(main.waveHits) + "    Accuracy : " + str(accuracy) + "%"
	$LabelWave4.text = "Wave Score : " + str(main.score - main.waveStartScore) + "    Total : " + str(main.score)
	$LabelWave5.text = "Shields : " + str(max(main.shields, 0)) + "%    Ship Hits : " + str(main.waveShieldHits)
	$LabelWave6.text = "Next Wave : " + str((main.currentWave + 1) * 3) + " Asteroids    Bombs : " + str(main.phaseBombsAvailable)

func _on_Timer_timeout():
	var borderNode = get_tree().get_root().find_child("pf", true, false)
	borderNode.show()
	queue_free()
