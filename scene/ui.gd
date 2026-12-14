extends CanvasLayer

@onready var number_coins: Label = $number_coins

var current_coins = 0

func add_coin(amount : int):
	current_coins += amount
	number_coins.text = "X" + str(current_coins)
