# ForceLab

### This is a 2D space physics simulation built around the 3 laws of Newton. Carry your probe through a gravity well and land safely on the docking pad.

## How to play?
Just fly your probe using your all four arrow keys [Left, Right, Up, Down] keys

<img width="1152" height="648" alt="MeteorDodger" src="screenshots/landing-page.png" />

## How to run?
1. `git clone https://github.com/aniket-dev-hub/ForceLab.git`
2. Open Godot 4 (or newer version).
3. Click import, select `project.godot` inside the folder.
4. Press **F5** to run the game (starts from `startMenu.tscn`).

## How it works?
This project is built around a few Godot scripts. `probe.gd` handles the main physics loop in `_physics_process(delta):` it reads arrow-key input with `Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")`, adds thrust and any active gravity well forces together, calculates acceleration with [a = F/m], updates velocity and position, wraps the ship around the screen edges, and draws the live force vectors and `Line2D` trail.

`dockingPad.gd` checks the probe's speed on impact, if you touch down at `50 px/s`or less it tints the pad green for **Mission Complete**, and faster than that tints it red for **Mission Failed**. `hud.gd` updates the live telemetry and triggers the win/loss overlay with `retry` and `menu` buttons, while `startMenu.gd` handles launching into the game or quitting.

A few tricky bugs came up while swapping in my custom pixel arts:
	1. The `retry` and `menu` buttons shrunk down to tiny dots until I changed them from `button` to `TextureButton` and set their `Custom Minimum Size`.
	2. Changingthe docking pad to a `Sprite2D` broke the tinting line because `Sprite2D` uses `.modulate` instead of `.color`.
	3. The thruster flames were hidden behind the ship sprite until I fixed their `Z Index` and moved their positions out to the edges of the probe.
Next, I want to build out the multi-level prgogression.

## Built with
* Godot 4 (GDScript)
* LibreSprite (for assets)

## AI Use
I used AI as a summarizer and debugging guide for going through GDScript syntax, Godot UI node settings, and layout fixes. The rest of the work like building the scenes, wiring the physics, deciding the flow, and drawing the assets were done by me.

## ENJOY YOUR FLIGHT, INTERSTELLAR!! LET'S SEE HOW SMOOTH YOU CAN DOCK ;)
