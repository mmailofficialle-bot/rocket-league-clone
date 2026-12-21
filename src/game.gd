# Game script for nivmo_1game - Rocket League clone
# Controls car and ball physics

extends Node3D

# Game settings
@export var ball_speed = 5.0
@export var car_speed = 10.0

# References
@onready var $Car = /root/scene_tree/root/Car
@onready var $Ball = /root/scene_tree/root/Ball

func _ready():
    print("🚗 nivmo_1game started!")
    print("Game: Rocket League style in Godot 4")
    
    # Initialize positions
    if $Car:
        $Car.position = Vector3(0, 0.5, 5)
    
    if $Ball:
        $Ball.position = Vector3(0, 1, 0)
        $Ball.velocity = Vector3(0, 0, 0)

func _physics_process(delta):
    # Handle car movement
    if $Car:
        _move_car(delta)
    
    # Handle ball physics
    if $Ball:
        _update_ball(delta)

func _move_car(delta):
    # Placeholder for car movement controls
    # In full implementation: use Input.get_vector() for WASD/arrows
    var input_dir = Vector3(0, 0, 0)
    
    # Simple AI movement for demo
    if Input.is_action_pressed("ui_right"):
        input_dir.z -= 1
    if Input.is_action_pressed("ui_left"):
        input_dir.z += 1
    if Input.is_action_pressed("ui_up"):
        input_dir.x -= 1
    if Input.is_action_pressed("ui_down"):
        input_dir.x += 1
    
    $Car.position += input_dir * car_speed * delta

func _update_ball(delta):
    if $Ball:
        # Basic ball movement
        $Ball.position += $Ball.velocity * delta
        
        # Simple ground collision (y=0)
        if $Ball.position.y <= 0:
            $Ball.position = Vector3($Ball.position.x, 0, $Ball.position.z)
            # Bounce effect
            $Ball.velocity.y = -$Ball.velocity.y * 0.5

# Input events for car control
func _input(event):
    pass