extends CharacterBody2D


var speed = 2000
var direction = 1
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var ray_cast_2d: RayCast2D = $RayCast2D
@onready var corp: Sprite2D = $corp




func _ready() :
	animation_player.play("walk")
func _physics_process(delta):
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	velocity.x = direction * speed 
	set_direction()
	move_and_slide()
	
func set_direction():
	if is_instance_valid(ray_cast_2d.get_collider()):
		var collide = ray_cast_2d.get_collider()
		if collide.is_in_group("tilemap"):
			if direction == 1:
				direction = -1
				ray_cast_2d.target_position = Vector2(10,0)
				corp.flip_h = true
			else:
				direction = 1
				ray_cast_2d.target_position = Vector2(10,0)
				corp.flip_h = false

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "joueur":
		pass # Replace with function body.
