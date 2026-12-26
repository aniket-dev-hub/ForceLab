### Session 1 - December 22
i am a kind of student who can't focus on studies as it feels boring to me when i read a pag full of text without even realising what even am reading...so i always thought if there was a way to see visually on what laws our nature follows and maintains...previosuly i didn't knew how to do it as our school labs were out of maintenance. But now that i know how to solve a problem i think i have an idea...
why don't we make a game for student where they can play and understand the concepts they felt boring when learning in schools or colleges..?

let's start from the fundamental phenomenon of the universe...that is force...

introducing my new game ForceLab...a zero-g thruster docking game where we can see free-body diagram live, right on the top of the ship as we fly...

but before jumping into the code i mapped out on paper pen, the core elements of the game so that i can decide the physics and nodes i will be requiring to make this game....the elements i mapped out as of now are:
1. **Probe** (`Area2D`) - it's gonna be our ship...
2. **Vector Overlay** (`_draw()`) - it's responsible for showing the live force direction arrows in real time
3. **Thruster Flames** - just a visual for showing the flames going opposite to the direction we applied...

## probe.gd
this is our ship...
1. it reads our inputs with `Input.get_vector("ui_left","ui_right","ui_right","ui_dowm")`,
2. calculates force using `netForce = inputDir * thrustForce`
3. applies newton's 2nd law of motion which says "f = ma" using `acceleration = netForce / mass`
4. uses euler integration (`velocity += acceleration * delta` and `position += velocity * delta`) since there's no friction...if we release our arrow keys the probe will drift forever in the space...
5. also i added `_draw()` with `queu_redraw()` and a custom function `draw_vector()` helper using `draw_line()` and `draw_circle()` ti render velocity (**lime-green**) and netForce (**orange-red**) arrows to see the live force application.

### Session 2 - December 22

## docking_pad.gd
this is the docking pad of our probe...where our probe lands
1. connects the built-in `area_entered` signal in `_ready()` using the `area_entered.connect(_on_area_entered)`
2. uses `area.velocity.length()` to get the scalar impact speed and compares it against `maxSafeSpeed` (`60` px/s)
3. if the probe enters at or below `60` px/s, the pad turns **lime green** and prints `Docked Safely!`....else it turns **crimson** and prints `Docking Failed - Crashed - Too fast`
4. i have tested both scenarios and it works...the images are available at screenshoot folder.

### Session 3 - December 22
so, i built another elements **HUD** which shows live physics numbers and thruster flames following newton's 3rd law
## hud.gd
1. connected `massSlider.value_changed` to update `probe.mass` live mid-flight and `resetButton.pressed` to call `get_tree().reload_current_scene()` for an instant reset after docking or crashing.
2. updated `statsLabel.text` every frame in `_process()` using `snapped()` to dispplay live force, acceleration (`forceMag / probe.mass`), and speed
3. verified that cranking mass upto `10.0 kg` keeps force the same while cutting acceleration by 5x

## thruster flames
thruster flames are added to `scenes/probes.tscn` by placing four `ColorRect` flames (`flameLeft`, `flameRight`, `flameUp`, `flameDown`) comes out and goes against the edge of the `body`

### Session 4 - December 23
## docking pad sizing and Area2D vs Rigidbody2D
1. i increased the docking pad size so that i can make it look a bit like a sci-fi ones...
2. also i noted why the probes were able to go inside the dokcing pad,...as the `Area2D` acts as a sensor rather than a solid body....though am looking forward to upgrade the dockingpad and probe to `RigidBody2D` in future..

## screen edge wrapping & trajectory trail
i added:
	1. **screen wrapping** i added `wrap_screen()` using `wrapf()` with a `20px` margin and `get_viewport_rect().size`...so the probe circles across the screens in iteration without loosing velocity
	2. **trajectory trail** also i added a trajectory trail which follows the direction of the probe...

### Session 5 - December 24 - 25
huhhh...designed all the assets for the game myself...took a lot of thinking and execution time....but am happy :)

### Session 6 - December 26 - 27
after a break i added the assets in the textures to the respective buttons and titles...i guess fitting my artworks into the game wasn't an easy job either.... hehe

## bugs
1. got an error stating `Error at (25, 27): Builtin type cannot be used as a name on its own.` because I wrote `func draw_vector(vector = Vector2, color = Color):` because i used `=` instead of `:`... in gdscript `:` means setting parameter type and `=` means setting fixed default values...
2. moving the probe with arrow key alsp moved the `massSlider` as keyboard focused was grabbed by the arrow keys...so i set the focus to `none` on `massSlider` in hub.tscn
3. got `Identifier "onDockingFinished" not declared in the current scope` because i mistyped `onDockingFinished` as `onDockingfinished`..
4. `PanelContainer` shifted towards the right after clicking reset....but it was just a output bug of the software when i close the output box and presses `F6` again the container was in right position
