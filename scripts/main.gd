extends Node2D

var CARDPATH = preload("res://scenes/Card.tscn")
var currentTray = 0

var vals = [0,0]

@onready var diceScene = get_node("SubViewportContainer//SubViewport//Control")

# Gameplay stages
# Stage A: Hand gets filled, either keep play or discard cards
# Stage B: The roll
# Stage C: The points calculated the power advantages made
# Loop

func _ready() -> void:
	
	#Add the dice to the tray
	diceScene.addDice(0)
	diceScene.addDice(1)

func _process(delta: float) -> void:
	
	#TODO Delete
	if Input.is_action_just_pressed("space"):
		diceScene.roll()
		
	#Check if user can draw
	if(Global.cardAreas.get("Hand").size() == 3):
		$Draw.disabled = true

func _on_control_done_rolling() -> void:
	
	#TODO Delete
	var red = 0
	var blue = 0
	for dice in diceScene.getDice():
		if(dice.getTeamId() == 0):
			blue += dice.getVal()
		else:
			red += dice.getVal()
	$DEBUG.text = "Red %d\nBlu %d" % [red, blue]
	

func _on_draw_pressed() -> void:
	var card:Card = CARDPATH.instantiate()
	card.setId(CardDefs.randID())
	add_child(card)
	card.z_index = 1
	
	
	card.position = Vector2(593 + (145 * Global.cardAreas.get("Hand").size() ), 700)
	Global.cardAreas.get("Hand").append(card)
	
