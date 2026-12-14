extends Area2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var ui: CanvasLayer = $"../ui"


func _ready():
	animation_player.play("coin")

func _on_body_entered(body: Node2D) -> void:
	if body.name == "joueur":
		ui.add_coin(1)
		queue_free()
