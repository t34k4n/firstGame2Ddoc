extends Area2D

signal hit

@export var speed = 400
#How fast the player will move (pixels/sec).
var screen_size
#Size of the game window.


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	screen_size = get_viewport_rect().size
	print(screen_size)
	hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	print("process calisiyor") 
	var velocity = Vector2.ZERO
	if Input.is_action_pressed(&"move_down"):
		velocity.y += 1
		print(velocity)
		print("move_down basıldı!")
	if Input.is_action_pressed(&"move_up"):
		velocity.y += -1
		print(velocity)
	if Input.is_action_pressed(&"move_right"):
		velocity.x += 1
		print(velocity)
	if Input.is_action_pressed(&"move_left"):
		velocity.x += -1
		print(velocity)
		
		
	if velocity.length() > 0:
		velocity = velocity.normalized() * speed
		print(velocity)
		$AnimatedSprite2D.play()
	else:
		$AnimatedSprite2D.stop()
		
	position += velocity * delta
	position = position.clamp(Vector2.ZERO, screen_size)
	
	if velocity.x != 0:
		$AnimatedSprite2D.animation = "walk"
		$AnimatedSprite2D.flip_v = false
		if velocity.x < 0:
			$AnimatedSprite2D.flip_h = true
		else:
			$AnimatedSprite2D.flip_h = false
	if velocity.y != 0:
		$AnimatedSprite2D.animation = "up"
		if velocity.y > 0:
			$AnimatedSprite2D.flip_v = true
		else:
			$AnimatedSprite2D.flip_v = false


func _on_body_entered(body: Node2D) -> void:
	hide()
	hit.emit()
	$CollisionShape2D.set_deferred("disabled", true)

func start(pos):
	print("start çağrıldı!")
	position = pos
	show()
	$CollisionShape2D.disabled = false
