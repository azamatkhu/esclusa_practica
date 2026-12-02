extends CharacterBody2D

@export var rapidez: float = 240.0

signal jugador_muerto

func _physics_process(_delta: float) -> void:
	var direccion := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = direccion * rapidez
	move_and_slide()

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("dron"):
		jugador_muerto.emit()
		self.queue_free()
