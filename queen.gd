extends CharacterBody2D

class_name Queen

@export var egg_lay_rate: float = 1.0  # eggs per second
var tilemap: TileMapLayer

var colony: Node
var assigned_chamber: int
var chambers
var eggs_produced: int = 0

func _ready():
	pass

func assign_to_chamber(chamber_index: int) -> void:
	assigned_chamber = chamber_index
	var chamber = chambers.get_chamber(chamber_index)
	var first_tile = chamber.tiles[0]
	global_position = tilemap.to_global(tilemap.map_to_local(first_tile))

func _process(delta):
	if assigned_chamber:
		eggs_produced += egg_lay_rate * delta
