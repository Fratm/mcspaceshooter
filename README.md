# Shooty McSpaceShooter

A side-scrolling space shooter built with the [Godot Engine](https://godotengine.org/).
Pilot your ship through waves of incoming asteroids, blast them to pieces, and
keep your shields up as long as you can.

## Requirements

- [Godot 4.7](https://godotengine.org/download/) (standard build — no C#/.NET needed)

The game was first written for Godot 3.x and has been ported to Godot 4.7.

## Running the game

**From the Godot editor**

1. Open Godot and choose **Import**.
2. Select the `project.godot` file in this folder.
3. Press **F5** (or the ▶ *Run Project* button).

**From the command line**

```sh
godot --path /path/to/mcspaceshooter
```

(If you installed Godot from Flathub, use `flatpak run org.godotengine.Godot --path ...`.)

## How to play

### Goal

Asteroids fly in from the right side of the screen. Destroy them before they
hit you or slip past the left edge. Clear every asteroid in a wave to move on to
the next one. The game ends when your shields reach zero.

### Controls

| Action           | Keyboard        | Gamepad          |
|------------------|-----------------|------------------|
| Move ship        | Arrow keys      | D-pad            |
| Fire laser       | Space           | Button 1 (B / ○) |
| Fire phase bomb  | F               | —                |
| Menu buttons     | Mouse click     | —                |

You fire one shot each time you press the fire button. Holding it down does
not auto-fire, so tap it quickly.

### Rules

- **Waves:** Wave 1 has 3 asteroids, and each new wave adds 3 more
  (wave 2 has 6, wave 3 has 9, and so on).
- **Destroying asteroids:** It takes 3 laser hits to destroy an asteroid.
  The first two hits crack it and are worth **10 points** each.
- **Escaped asteroids:** An asteroid that reaches the left edge of the
  screen disappears. You don't score for it.
- **Shields:** You start with 100% shields. An asteroid that hits your ship
  costs **25%**, so four collisions and your ship is destroyed.
- **Shield bonus:** A hit on an asteroid occasionally releases a spinning
  bonus item. Fly into it to restore **15%** shields (up to 100%).
- **Phase bombs:** You get **2 phase bombs per game**. They are not refilled
  between waves. A bomb expands outward from your ship and damages any
  asteroid it touches. Only one bomb can be active at a time.

### Screens

- **Title screen:** *Start* begins a new game, *About* shows the credits and
  license, *Quit* exits.
- **HUD:** Bombs remaining (top left), asteroids remaining (top right), and
  score, wave and shield bar (along the bottom).
- **Wave stats:** Between waves, a summary screen shows:
  - asteroids destroyed and escaped
  - shots fired, hits and accuracy
  - points earned this wave and your total score
  - shields left and how many times your ship was hit
  - how big the next wave will be and how many bombs you have left
- **Game over:** Shows your final score and wave, with *Play Again*,
  *About* and *Quit* buttons.

### Debug keys

These developer shortcuts are still enabled:

| Key | Effect                                          |
|-----|-------------------------------------------------|
| B   | Spawn a shield bonus item                       |
| N   | Spawn a UFO                                     |
| H   | Move your ship back to its starting position    |

## Project layout

| File                  | Purpose                                                      |
|-----------------------|--------------------------------------------------------------|
| `Main.tscn` / `Main.gd` | Entry scene: game state, wave spawning, stats, game over   |
| `IntroScreen.tscn`    | Title screen with the menu buttons                           |
| `PlayField.tscn`      | Play area: background, screen borders, HUD overlay, music    |
| `Player.tscn`         | The player's ship, its movement and weapons                  |
| `Asteroid.tscn`       | Asteroids: damage, explosions, scoring, bonus drops          |
| `Bullet.tscn`         | Laser shots                                                  |
| `PhaseBomb.tscn`      | The expanding phase bomb                                     |
| `bonusItem.tscn`      | Shield bonus pickup                                          |
| `NextWave.tscn`       | Between-wave stats screen                                    |
| `gameover.tscn`       | Game over screen                                             |
| `about.tscn`          | Credits and license screen                                   |
| `assets/`             | Graphics, fonts, music, sound effects and video              |

## Exporting

The project includes a **Linux/X11** export preset. To build a standalone
copy, install the Godot 4.7 export templates (*Editor → Manage Export
Templates*), then use *Project → Export*. To export for another platform, add
a preset for it in the same dialog.

## Credits

- **Game design and code:** Steve "Fratm" Johnson. Website:
  <https://www.fratm.com>
- **Ship and asteroid art:** MillionthVector
  (<http://millionthvector.blogspot.de>), licensed under
  [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).
- **Sound effects:** K.L. Jonasson, Triki Minut Interactive
  (<http://www.trikiminut.com>). See `assets/sounds/` for details.
- **Alien sprite:** Carlos Alface (<http://carlosalface.blogspot.pt/>).
- **Fonts:** Digital-7 by Style-7, plus Hack, Neuropol and Spaceman. See
  `assets/fonts/` for details.

## License

Copyright (C) 2019 Steve "Fratm" Johnson.

Shooty McSpaceShooter is free software: you can redistribute it and/or modify
it under the terms of the GNU General Public License as published by the Free
Software Foundation, either version 3 of the License, or (at your option) any
later version. See [`LICENSE`](LICENSE) for the full text.

The GPL covers the game's code and the project files written for it.
Third-party assets keep their own licenses, as listed under
[Credits](#credits).
