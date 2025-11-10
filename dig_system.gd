extends Node

class_name DigSystem
@onready var tilemap: TileMapLayer

const DIG_COST: float = 100.0
var dig_progress: Dictionary = {}

var tile_to_chamber: Dictionary = {}


signal tile_dug(tile_pos: Vector2i)

func _ready():
	if not tilemap:
		push_error("DigSystem: Could not find TileMapLayer named 'Map'")

func dig_tile(tile_pos: Vector2i, amount: float) -> void:
	if not tilemap:
		return
	
	# Check if tile is already dug
	var cell_source = tilemap.get_cell_source_id(tile_pos)
	if cell_source == -1:  # Empty cell, already dug
		return
	
	if tile_pos not in dig_progress:
		dig_progress[tile_pos] = 0.0
	
	dig_progress[tile_pos] += amount
	
	if dig_progress[tile_pos] >= DIG_COST:
		_finish_dig(tile_pos)

func _finish_dig(tile_pos: Vector2i) -> void:
	# Erase the cell to create tunnel
	tilemap.erase_cell(tile_pos)
	dig_progress.erase(tile_pos)
	tile_dug.emit(tile_pos)

func get_dig_progress(tile_pos: Vector2i) -> float:
	return dig_progress.get(tile_pos, 0.0)

func get_dig_progress_normalized(tile_pos: Vector2i) -> float:
	return clamp(get_dig_progress(tile_pos) / DIG_COST, 0.0, 1.0)

func is_diggable(tile_pos: Vector2i) -> bool:
	if not tilemap:
		return false
	var cell_source = tilemap.get_cell_source_id(tile_pos)
	return cell_source != -1  # Not already dug

func excavate_chamber(center: Vector2i, width: int, height: int) -> void:
	"""Instantly excavate a rectangular chamber for testing"""
	for x in range(center.x - width / 2, center.x + width / 2):
		for y in range(center.y - height / 2, center.y + height / 2):
			var tile_pos = Vector2i(x, y)
			if is_diggable(tile_pos):
				dig_tile(tile_pos, DIG_COST)

func register_chamber_tiles(chamber_index: int, tiles: Array[Vector2i]) -> void:
	for tile in tiles:
		tile_to_chamber[tile] = chamber_index

func get_chamber_for_tile(tile: Vector2i) -> int:
	return tile_to_chamber.get(tile, -1)
