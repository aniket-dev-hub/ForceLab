extends Area2D

signal dockingFinished(success: bool, impactSpeed: float)

# here we are assigning max speed in pixels / second, which is allowed for safe docking
var maxSafeSpeed = 50
@onready var visual = $visual

func _ready():
	# connects the built-in Area2D
	area_entered.connect(_on_area_entered)
	
func _on_area_entered(area: Area2D):
	# making sure the Area2D entred is our probe itself
	if not ("velocity" in area):
		return
		
	var impactSpeed = area.velocity.length()
	var isSafe = impactSpeed <= maxSafeSpeed
	
	if isSafe:
		print("Docked Safely! Impact speed: ", snapped(impactSpeed, 0.1), "px/s")
		visual.modulate = Color.LIME_GREEN
	else:
		print("Dcoking Failed - Crashed - Too fast: ", snapped(impactSpeed, 0.1), "px/s (max: ", maxSafeSpeed, ")")
		visual.modulate = Color.CRIMSON
		
	dockingFinished.emit(isSafe, impactSpeed)
		
	# here we stop the probe for inspecting the results
	area.velocity = Vector2(0,0)
	area.netForce = Vector2(0,0)
	area.set_physics_process(false)
	area.queue_redraw()
