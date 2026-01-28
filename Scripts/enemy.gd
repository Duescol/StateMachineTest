extends CharacterBody2D



func _on_hurt_area_entered(area: Area2D) -> void:
	if area.is_in_group("PlayerDamage"):
		queue_free()
