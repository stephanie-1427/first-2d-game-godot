extends Area2D
signal hit

# @export puts the varient in the node properties
@export var speed = 400 # speed of player
var screen_size # size of game window


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	screen_size = get_viewport_rect().size
	hide()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var velocity = Vector2.ZERO
	if Input.is_action_pressed("move_right"):
		velocity.x += 1
	if Input.is_action_pressed("move_left"):
		velocity.x -= 1
	if Input.is_action_pressed("move_up"):
		velocity.y -= 1
	if Input.is_action_pressed("move_down"):
		velocity.y += 1

	if velocity.length() > 0:
		# normalize the velocity for diagonal movement (vector math)
		velocity = velocity.normalized() * speed
		# $ is shorthand for get_node()
		$AnimatedSprite2D.play()
	else:
		$AnimatedSprite2D.stop()

	# clamping a value = restricting to given range
	# delta refers to frame length (amount of time previous frame took to complete)
	position += velocity * delta
	position = position.clamp(Vector2.ZERO, screen_size)

	if velocity.x != 0:
		$AnimatedSprite2D.animation = "walk"
		$AnimatedSprite2D.flip_v = false
		$AnimatedSprite2D.flip_h = velocity.x < 0
	elif velocity.y != 0:
		$AnimatedSprite2D.animation = "up"
		$AnimatedSprite2D.flip_v = velocity.y > 0

func start(pos):
	position = pos
	show()
	$CollisionShape2D.disabled = false

func _on_body_entered(body: Node2D) -> void:
	hide() # player disappears after being hit
	hit.emit()
	$CollisionShape2D.set_deferred("disabled", true)

	
