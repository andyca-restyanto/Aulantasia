class_name CastleLift
extends Interactable
## Lift Gimble di markas. Berdiri di titik yang sama di keempat lantai, dan memakainya langsung membuka
## daftar lantai (`lift.stops` di `castle.json`) tanpa harus berbicara dengan Gimble.


func interact(_player_position: Vector3) -> void:
	EventBus.castle_lift_requested.emit()
