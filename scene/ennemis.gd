extends CharacterBody2D
var speed = 2000
var direction = 1
const JUMP_VELOCITY = -300
@onready var corp: Sprite2D = $Corp
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var ray_cast_2d: RayCast2D = $RayCast2D
@export var special = false
@export var special_color : Color

func _ready():
	animation_player.play("walk")
	if special:
		speed = 8000
		corp.modulate = special_color




func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	velocity.x = direction * speed * delta
	set_direction()
	move_and_slide()
	
func set_direction():
	if is_instance_valid(ray_cast_2d.get_collider()):
		var collide = ray_cast_2d.get_collider()
		if collide.is_in_group("tilemap"):
			print(direction)
			if direction == 1:
				direction = -1
				ray_cast_2d.target_position = Vector2(-10,0)
				corp.flip_h =true
			else: 
				direction = 1
				ray_cast_2d.target_position = Vector2(10,0)
				corp.flip_h = false
				
				



func _on_killzone_body_entered(body):
	if body.name == "joueur":
		get_tree().reload_current_scene()


func _on_kill_body_entered(body):
	if body.name == "joueur":
		animation_player.play("kill")


func _on_animation_player_animation_finished(anim_name):
	if anim_name == "kill":
		queue_free()
