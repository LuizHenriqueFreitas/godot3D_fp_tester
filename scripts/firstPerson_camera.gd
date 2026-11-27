extends Node3D

var sensitivity = 0.2

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		# deg_to_rad() transforma os graus em radianos 
		get_parent().rotate_y(deg_to_rad(-event.relative.x * sensitivity))
		rotate_x(deg_to_rad(-event.relative.y * sensitivity))
		
		# limitando a visão vertical do player para que ele não de 360º, trabalhando em 180, 90º pra baixo e 90º pra cima
		rotation.x = clamp(rotation.x, deg_to_rad(-90), deg_to_rad(90))
