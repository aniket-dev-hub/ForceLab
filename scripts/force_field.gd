extends Area2D

enum FieldType {drag, gravity}

var fieldType = FieldType.drag
var radius = 90
var dragCoeff = 1.5
var gravityAcc = 120

@onready var collisionShape = $CollisionShape2D

# Called when the node enters the scene tree for the first time.
func _ready():
	z_index= -2
	
	var circle = CircleShape2D.new()
	circle.radius = radius
	collisionShape.shape = circle
	
	area_entered.connect(onAreaEntered)
	area_exited.connect(onAreaEntered)
	queue_redraw()
	
func getForceFor(probe):
	if fieldType == FieldType.drag:
		return -probe.velocity * dragCoeff
		
	else:
		var toCentre = Vector2(global_position - probe.global_position)
		if toCentre.length() < 10.0:
			return Vector2(0,0)
		return toCentre.normalized() * gravityAcc * probe.mass
		
func onAreaEntered(area):
	if area.has_method("addForceField"):
		area.addForceField(self)
		
func onAreaExited(area):
	if area.has_method("removeForceField"):
		area.removeForceField(self)
		
func _draw():
	if fieldType == FieldType.drag:
		draw_circle(Vector2(0,0), radius, Color(0, 0.85, 0.75, 0.22))
		draw_arc(Vector2(0,0), radius, 0, TAU, 48, Color(0, 0.85, 0.75, 0.75), 2.5)
		
		draw_circle(Vector2(0,0), radius, Color(0.65, 0.35, 1, 0.22))
		draw_arc(Vector2(0,0), radius, 0, TAU, 48, Color(0.65, 0.35, 1, 0.75), 2.5)
		draw_circle(Vector2(0,0), 8, Color(0.8, 0.65, 1, 0.9))
