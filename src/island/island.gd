extends Node2D
## The island screen: paints the tile layers and places the sprites from an IslandLayout.

const TILE := 16
const ATLAS_SIZE := Vector2i(10, 5)
const TILES_DAY := preload("res://assets/island/tiles-day.png")
const TILES_NIGHT := preload("res://assets/island/tiles-night.png")
## id -> [day texture, night texture]
const SPRITES := {
	"pier":
	[preload("res://assets/island/pier-day.png"), preload("res://assets/island/pier-night.png")],
	"lighthouse":
	[
		preload("res://assets/island/lighthouse-day.png"),
		preload("res://assets/island/lighthouse-night.png")
	],
	"tree":
	[preload("res://assets/island/tree-day.png"), preload("res://assets/island/tree-night.png")],
	"sapling":
	[
		preload("res://assets/island/sapling-day.png"),
		preload("res://assets/island/sapling-night.png")
	],
	"bush":
	[preload("res://assets/island/bush-day.png"), preload("res://assets/island/bush-night.png")],
	"rocks":
	[preload("res://assets/island/rocks-day.png"), preload("res://assets/island/rocks-night.png")],
	"rock-mid":
	[
		preload("res://assets/island/rock-mid-day.png"),
		preload("res://assets/island/rock-mid-night.png")
	],
	"rock-tiny":
	[
		preload("res://assets/island/rock-tiny-day.png"),
		preload("res://assets/island/rock-tiny-night.png")
	],
	"sea-rock":
	[
		preload("res://assets/island/sea-rock-day.png"),
		preload("res://assets/island/sea-rock-night.png")
	],
}

@export var layout: IslandLayout
@export var night := false:
	set(value):
		night = value
		if is_node_ready():
			_paint()

var _props: Array[Sprite2D] = []

@onready var _sea: TileMapLayer = $Sea
@onready var _shore: TileMapLayer = $Shore
@onready var _grass: TileMapLayer = $Grass
@onready var _pier: Sprite2D = $Pier
@onready var _actors: Node2D = $Actors


func _ready() -> void:
	var tile_set := _make_tile_set()
	for layer: TileMapLayer in [_sea, _shore, _grass]:
		layer.tile_set = tile_set
	_paint()


func _make_tile_set() -> TileSet:
	var tile_set := TileSet.new()
	tile_set.tile_size = Vector2i(TILE, TILE)
	for texture: Texture2D in [TILES_DAY, TILES_NIGHT]:
		var source := TileSetAtlasSource.new()
		source.texture = texture
		source.texture_region_size = Vector2i(TILE, TILE)
		tile_set.add_source(source)  # ids 0 (day) and 1 (night)
		for y in ATLAS_SIZE.y:
			for x in ATLAS_SIZE.x:
				source.create_tile(Vector2i(x, y))
	return tile_set


func _paint() -> void:
	var source := 1 if night else 0
	var rows := layout.rows
	for layer: TileMapLayer in [_sea, _shore, _grass]:
		layer.clear()
	for y in rows.size():
		for x in rows[y].length():
			var cell := Vector2i(x, y)
			var terrain := IslandTiles.terrain_at(rows, cell)
			_sea.set_cell(cell, source, IslandTiles.sea_tile(rows, cell))
			if terrain >= IslandTiles.Terrain.SAND:
				_shore.set_cell(cell, source, IslandTiles.shore_tile(rows, cell))
			if terrain == IslandTiles.Terrain.GRASS:
				_grass.set_cell(cell, source, IslandTiles.grass_tile(rows, cell))
	var pier_cell := IslandTiles.pier_cell(rows)
	_pier.visible = pier_cell != IslandTiles.INVALID
	_pier.texture = SPRITES["pier"][source]
	_pier.position = pier_cell * TILE
	for old in _props:
		old.queue_free()
	_props.clear()
	for prop in layout.props:
		var sprite := Sprite2D.new()
		sprite.texture = SPRITES[prop["id"]][source]
		sprite.centered = false
		sprite.offset = Vector2(0, -sprite.texture.get_height())
		sprite.position = prop["at"]
		_actors.add_child(sprite)
		_props.append(sprite)


## Adds a character to the y-sorted layer shared with the props. Its `position` is its feet.
func add_actor(actor: Node2D) -> void:
	_actors.add_child(actor)


func can_stand(point: Vector2i) -> bool:
	return IslandWalk.can_stand(layout, point)
