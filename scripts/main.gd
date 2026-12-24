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
	if !Global.cardAreas.get("Hand").has(null):
		$Draw.disabled = true
	else:
		$Draw.disabled = false

func _on_control_done_rolling() -> void:
	#TODO Delete
	var red = 0
	var blue = 0
	for dice in diceScene.getDice():
		if(dice.getTeamId() == 0):
			blue += dice.getVal()
		else:
			red += dice.getVal()
	
 	print(Global.cardAreas.get("Dice")[blue].getId())
	blue = CardDefs.d.get(Global.cardAreas.get("Dice")[blue].getId() ).get("func").call(blue+1)
	$DEBUG.text = "Red %d\nBlu %d" % [red, blue]
	

func _on_draw_pressed() -> void:
	var card:Card = CARDPATH.instantiate()
	card.setId(CardDefs.randID())
	add_child(card)
	card.z_index = 1
	var setIndex = Global.cardAreas.get("Hand").find(null)
	Global.cardAreas.get("Hand").set( setIndex, card )
	card.position = Global.cardLocations.get("Hand")[setIndex]
	
