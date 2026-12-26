extends CanvasLayer

@export var probe: Area2D
@export var dockingPad: Area2D

const banner_complete: Texture2D = preload("res://assets/mission-complete.png")
const banner_failed: Texture2D = preload("res://assets/mission-failed.png")

@onready var statusLabel = $PanelContainer/VBoxContainer/statsLabel
@onready var massLabel = $PanelContainer/VBoxContainer/massLabel
@onready var massSlider = $PanelContainer/VBoxContainer/massSlider
@onready var resetButton = $PanelContainer/VBoxContainer/resetButton
@onready var resultOverlay = $resultOverlay
@onready var resultcard = $resultOverlay/CenterContainer/resultcard
@onready var resultTitle = $resultOverlay/CenterContainer/resultcard/VBoxContainer/resultTitle
@onready var resultSubtitle = $resultOverlay/CenterContainer/resultcard/VBoxContainer/resultSubtitle
@onready var retry = $resultOverlay/CenterContainer/resultcard/VBoxContainer/HBoxContainer/retry
@onready var menu = $resultOverlay/CenterContainer/resultcard/VBoxContainer/HBoxContainer/menu

func _ready():
	resultOverlay.visible = false
	massSlider.value_changed.connect(onMassChanged)
	resetButton.pressed.connect(onResetPressed)
	menu.pressed.connect(onMenuPressed)
	retry.pressed.connect(onResetPressed)
	
	statusLabel.text = "Status: In Flight"
	
	if probe:
		massSlider.value = probe.mass
		massLabel.text = "Mass (m): " + str(probe.mass) + "kg"
		
	if dockingPad:
		dockingPad.dockingFinished.connect(onDockingFinished)
			
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if not probe:
		return
		
	var forceMag = probe.netForce.length()
	var accelMag = forceMag / probe.mass
	var speed = probe.velocity.length()
	
	statusLabel.text = (
		"Force (F): " + str(snapped(forceMag, 0.1)) + "N\n" +
		"Acceleration (a): " + str(snapped(accelMag, 0.1)) + "px/s^2\n" +
		"Speed (v): " + str(snapped(speed, 0.1)) + "px/s"
	)
	
func onDockingFinished(success: bool, impactSpeed: float):
	var speedStr = str(snapped(impactSpeed, 0.1)) + "px/s"
	var maxSpeedStr = str(dockingPad.maxSafeSpeed) + "px/s"
	
	if success:
		statusLabel.text = "Docked Safely! (" + speedStr + ")"
		statusLabel.modulate = Color.LIME_GREEN
		
		resultTitle.texture = banner_complete
		resultSubtitle.text = "Smooth touchdown at " + speedStr
	else:
		statusLabel.text = "Crash! Too Fast (" + speedStr + ")"
		statusLabel.modulate = Color.CRIMSON
		
		resultTitle.texture = banner_failed
		resultSubtitle.text = "Impact: " + speedStr + " (Max safe: " + maxSpeedStr + ")"
		
	resultOverlay.modulate.a = 0
	resultOverlay.visible = true
	await get_tree().process_frame
	
	resultcard.pivot_offset = resultcard.size / 2
	resultcard.scale = Vector2(0.75, 0.75)
	
	var tween = create_tween().set_parallel(true)
	tween.tween_property(resultOverlay, "modulate:a", 1, 0.2)
	tween.tween_property(resultcard, "scale", Vector2.ONE, 0.35).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	
func onMenuPressed():
	get_tree().change_scene_to_file("res://scenes/start_menu.tscn")
		
func onMassChanged(newMass):
	if probe:
		probe.mass = newMass
		massLabel.text = "Mass (m): " + str(newMass) + "kg"
		
func onResetPressed():
	get_tree().reload_current_scene()
