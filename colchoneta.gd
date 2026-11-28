extends Area2D

const FUERZA_REBOTE = -700.0

func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		body.velocity.y = FUERZA_REBOTE
		body.velocity.x = randi_range(-700,700)
