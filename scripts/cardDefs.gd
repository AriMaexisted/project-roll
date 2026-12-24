extends Node

var d = {
	"Blank":{
		"image": PlaceholderTexture2D.new()
	},
	"Fire 1":{
		"image":load("res://assets/cards/Droplet.png"),
		"func": Callable.create(self, "add").bind(1)
	}
}

func add(num1:int, num2:int) -> int:
	return num1 + num2

func randID() -> String:
	return d.keys().slice(1).pick_random()



	#"Water 1":{
		#"image":load("res://assets/Water1.png")
	#},
	#"Add 2":{
		#"image":load("res://assets/Add2.png")
	#},
