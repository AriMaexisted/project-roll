class_name Card extends Node2D

#-----------------------------ID Handling

@export var id = "blank"
var defs = CardDefs.d

func setId(cardID:String):
	id = cardID
	
func getId() -> String:
	return id
	
#-----------------------------Dragging controls

var mouseInside = false
var heldDown = false

func _on_control_mouse_entered() -> void:
	if( !Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) ):
		mouseInside = true

func _on_control_mouse_exited() -> void:
	mouseInside = false
	
func mouseLocation() -> String:
	var keys = Global.cardLocations.keys()
	var result = "Null"
	for key in keys:
		for ind in Global.cardLocations.get(key).size():
			var location = Global.cardLocations.get(key)[ind]
			if(
				get_global_mouse_position().x > location.x &&
				get_global_mouse_position().x < location.x+125 &&
				get_global_mouse_position().y > location.y &&
				get_global_mouse_position().y < location.y+180
			):
				result = "%s|%d" % [key, ind]
	return result

func myLocation() -> String:
	var keys = Global.cardAreas.keys()
	var impKey = ""
	var impInd = 0
	var result = "Null"
	for key in keys:
		for ind in Global.cardAreas.get(key).size():
			if Global.cardAreas.get(key)[ind] == self:
				impKey = key
				impInd = ind
	result = "%s|%d" % [impKey, impInd]
	return result



func _process(delta: float) -> void:
	#----------------------DC
	if ( Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) && mouseInside || heldDown):
		position = get_global_mouse_position() - Vector2(62.5,60)
		heldDown = true
	if( !Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) && heldDown ):
		heldDown = false
		var loco = mouseLocation()
		print(loco.split("|")[0])
		if(loco=="Null" || Global.cardAreas.get(loco.split("|")[0])[loco.split("|")[1].to_int()] != null):
			var impKey = myLocation().split("|")[0]
			var impInd = myLocation().split("|")[1].to_int()
			position = Global.cardLocations.get(impKey)[impInd]
		else:
			var impKey = loco.split("|")[0]
			var impInd = loco.split("|")[1].to_int()
			position = Global.cardLocations.get(impKey)[impInd]
			var prevKey = myLocation().split("|")[0]
			var prevInd = myLocation().split("|")[1].to_int()
			Global.cardAreas.get(prevKey)[prevInd] = null
			Global.cardAreas.get(impKey)[impInd] = self
			
			
		
		
		
		
	$DEBUG.text = "mouseInside: %s\nheldDown: %s" % [mouseInside, heldDown]
	
	#----------------------IDH
	$Sprite2D.texture = defs.get(id).get("image")



# Is the card near an area?
#Yes, put card at that area
#No, put card back at original area
