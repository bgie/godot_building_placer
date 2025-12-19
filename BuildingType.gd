extends Resource
class_name BuildingType

@export var name: String
@export var scene: PackedScene # The actual building model/node
@export var icon: Texture2D
@export var cost: int = 0
@export var size: Vector2i = Vector2i(1, 1)
