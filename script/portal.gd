extends Area2D

@export var target_scene: PackedScene
@export var hide_sprite = false
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@export var amount_coin_need = 20
@onready var ui: CanvasLayer = $"../ui"
@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _on_body_entered(body: Node2D) -> void:
	if body.name == "joueur" && ui.current_coins >= amount_coin_need:
		get_tree().change_scene_to_packed(target_scene)
		
func _ready():
	animation_player.play("idle")
	if !hide_sprite:
		animated_sprite_2d.visible = true
		
