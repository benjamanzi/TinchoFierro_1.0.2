extends Area2D
@export var itemName = "Moneda"
var value = 1

func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D: 
		print("Moneda recolectada")
		body.add_to_inventory(itemName, value)
		queue_free()
