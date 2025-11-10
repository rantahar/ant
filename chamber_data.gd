extends Node

class_name ChamberData

var chambers: Array[Dictionary] = []

func _get_rectangle_tiles(center: Vector2i, width: int, height: int) -> Array[Vector2i]:
	var tiles: Array[Vector2i] = []
	for x in range(center.x - width / 2, center.x + width / 2):
		for y in range(center.y - height / 2, center.y + height / 2):
			tiles.append(Vector2i(x, y))
	return tiles


func add_chamber(tiles: Array[Vector2i]) -> int:
	var chamber = {
		"tiles": tiles,
		"index": chambers.size()
	}
	chambers.append(chamber)
	return chamber.index

func get_chamber(index: int) -> Dictionary:
	return chambers[index]

func get_chamber_size(index: int) -> int:
	return chambers[index].tiles.size()

func get_chambers() -> Array[Dictionary]:
	return chambers
