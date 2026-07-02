class_name Card extends Node2D

#-----------------------------ID Handling

@export var id = "blank"
var defs = CardDefs.d

func setId(cardID:String):
	id = cardID
	
#-----------------------------Dragging controls

var mouseInside = false
var heldDown = false

func _on_control_mouse_entered() -> void:
	if( !Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) ):
		mouseInside = true

func _on_control_mouse_exited() -> void:
	mouseInside = false



func _process(delta: float) -> void:
	#----------------------DC
	if ( Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) && mouseInside || heldDown):
		position = get_global_mouse_position() - Vector2(62.5,60)
		heldDown = true
	if( !Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) ):
		heldDown = false
	if($DEBUG != null):
		$DEBUG.text = "mouseInside: %s\nheldDown: %s" % [mouseInside, heldDown]
	
	#----------------------IDH
	if($Sprite2D != null):
		$Sprite2D.texture = defs.get(id).get("image")
