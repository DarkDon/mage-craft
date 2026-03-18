extends CharacterBody2D
@onready var anim: AnimationPlayer = $anim
@onready var sprite: Sprite2D = $sprite
@onready var interact_area: Area2D = $interact_area
@export var mov_speed : float = 250.0


func _ready() -> void:
	pass

func _physics_process(delta: float) -> void:
	player_movement()
	get_interactable()

func player_movement() ->void:
	var direction = Input.get_vector("mov_left","mov_right","mov_up","mov_down").normalized()
	velocity = direction * mov_speed
	move_and_slide()
	if direction.x != 0:
		anim.play("move")
	else:
		anim.play("idle")
	if direction.x < 0:
		sprite.flip_h = true
	elif direction.x > 0:
		sprite.flip_h = false
		
func get_interactable() -> void:
	var interactables = interact_area.get_overlapping_areas()
	for interact in interactables:
		if interact is Interactable and interact.can_interact:
			if Input.is_action_just_pressed("interact"):
				interact.interact()
			return
