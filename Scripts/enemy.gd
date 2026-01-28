extends CharacterBody2D



func _on_hurt_area_entered(area: Area2D) -> void:
	if area.is_in_group("PlayerDamage"):
		area.get_parent().velocity.y = 120
		queue_free()
