extends TextureButton

@export var building: BuildingType:
	set(b):
		building = b
		$TextureRect.texture = b.icon
	get:
		return building
