extends Node

var teamColors:Array[Color] = [
	Color(0.0, 0.0, 1.0, 1.0),
	Color(1.0, 0.0, 0.0, 1.0),
	]

var handCards:Array[Card]

var cardTrays:Array[Array]

var cardAreas: Dictionary = {
	"Hand": [null, null, null] as Array[Card]
}

var cardLocations: Dictionary = {
	"Hand": [Vector2(593,700),Vector2(738,700),Vector2(883,700)]	
}
