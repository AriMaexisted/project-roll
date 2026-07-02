extends Node

var d = {
	"Blank":{
		"image": PlaceholderTexture2D.new()
	},
	"Fire 1":{
		"image":load("res://assets/Fire1.png")
	},
	"Water 1":{
		"image":load("res://assets/Water1.png")
	},
	"Add 2":{
		"image":load("res://assets/Add2.png")
	},
}

func randID() -> String:
	return d.keys().slice(1).pick_random()
