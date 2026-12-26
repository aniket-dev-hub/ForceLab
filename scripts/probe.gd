extends Area2D

# setting up the physics variables...
var mass = 2
var thrustForce = 200
var maxTrailPoints = 120
var trailPointSpacing = 4

var velocity = Vector2(0,0)
var thrustVector = Vector2(0,0)
var externalForce = Vector2(0,0)
var activeFields = []
var netForce = Vector2(0,0)

@onready var flameLeft = $flameLeft
@onready var flameRight = $flameRight
@onready var flameUp = $flameUp
@onready var flameDown = $flameDown
@onready var trail = $trail

func _ready():
	updateThrusters(Vector2(0,0))
	
	trail.top_level = true
	trail.global_position = Vector2(0,0)
	trail.global_rotation = 0
	trail.clear_points()

func addForceField(field):
	if not activeFields.has(field):
		activeFields.append(field)

func removeForceField(field):
	activeFields.erase(field)

# this is the physics loop
func _physics_process(delta):
	var inputDir = Vector2(Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down"))
	thrustVector = inputDir * thrustForce
	
	updateThrusters(inputDir)
	
	externalForce = Vector2(0,0)
	for field in activeFields:
		if is_instance_valid(field):
			externalForce += field.getForceFor(self)
	
	netForce = thrustVector + externalForce
	
	var acceleration = Vector2(netForce / mass)
	velocity += acceleration * delta
	position += velocity * delta
	
	if wrapScreen():
		trail.clear_points()
		
	updateTrail()
	queue_redraw()
	
func wrapScreen():
	var screenSize = Vector2(get_viewport_rect().size)
	var margin = 20
	var oldPosition = Vector2(position)
	
	position.x = wrapf(position.x, -margin, screenSize.x + margin)
	position.y = wrapf(position.y, -margin, screenSize.y + margin)
	
	return oldPosition.distance_to(position) > 100
	
func updateThrusters(dir):
	flameLeft.visible = dir.x > 0
	flameRight.visible = dir.x < 0
	flameUp.visible = dir.y > 0
	flameDown.visible = dir.y < 0
	
func updateTrail():
	var pointCount = trail.get_point_count()
	if pointCount == 0 or global_position.distance_to(trail.get_point_position(pointCount - 1)) >= trailPointSpacing:
		trail.add_point(global_position)
		if trail.get_point_count() > maxTrailPoints:
			trail.remove_point(0)
	
func _draw():
	if not is_physics_processing():
		return
		
	if velocity.length() > 1:
		draw_vector(velocity * 0.5, Color.LIME_GREEN)
	
	if externalForce.length() > 1:
		if thrustVector.length() > 1:
			draw_vector(thrustVector * 0.25, Color.GOLD)
		draw_vector(externalForce * 0.25, Color.CYAN)
		
	if netForce.length() > 1:
		draw_vector(netForce * 0.25, Color.ORANGE_RED)
		
func draw_vector(vector: Vector2, color: Color):
	draw_line(Vector2(0,0), vector, color, 3)
	draw_circle(vector, 4.5, color)
