extends Node2D

@onready var tilemap: TileMapLayer = $Map
@onready var camera: Camera2D = $Camera2D
var dig_system: DigSystem
var chambers = ChamberData.new()

@onready var colonies: Node = $Colonies
@onready var player_colony: Node = $Colonies/PlayerColony
@onready var player_queens: Node = $Colonies/PlayerColony/Queens

func _ready():
	dig_system = DigSystem.new()
	dig_system.tilemap = tilemap

	# Create starting chambers for testing
	var chamber1_index = create_chamber(Vector2i(20, 10), 8, 6)
	var chamber2_index = create_chamber(Vector2i(50, 10), 8, 6)
	
	# Center camera on first chamber
	var chamber_center = tilemap.to_global(tilemap.map_to_local(Vector2i(20, 10)))
	camera.global_position = chamber_center
	
	# Create first queen in player colony
	var queen = preload("res://queen.tscn").instantiate()
	queen.chambers = chambers
	queen.tilemap = tilemap
	player_queens.add_child(queen)
	queen.assign_to_chamber(chamber1_index)
	queen.global_position = chamber_center


func create_chamber(center: Vector2i, width: int, height: int) -> int:
	var tiles = chambers._get_rectangle_tiles(center, width, height)
	var chamber_index = chambers.add_chamber(tiles)
	dig_system.register_chamber_tiles(chamber_index, tiles)
	dig_system.excavate_chamber(center, width, height)
	
	return chamber_index
