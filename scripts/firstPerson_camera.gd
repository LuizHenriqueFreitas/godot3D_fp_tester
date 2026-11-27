extends Camera3D

@export var mouse_sensitivity: float = 0.15

var pitch: float = 0.0

@onready var player: CharacterBody3D = get_parent().get_parent()


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		# Horizontal rotation: Player
		player.rotate_y(deg_to_rad(-event.relative.x * mouse_sensitivity))

		# Vertical rotation: Camera
		pitch -= event.relative.y * mouse_sensitivity
		pitch = clampf(pitch, -89.0, 89.0)

		rotation_degrees.x = pitch
