extends Node2D
## Parkuebersicht: zeichnet Gelaende und Wege und reagiert auf Gebaeudeklicks.

const WORLD_CELLS: Vector2i = Vector2i(40, 22)
const PATH_RECTS: Array[Rect2i] = [Rect2i(0, 10, 40, 2), Rect2i(19, 12, 2, 10)]
const ENTRANCE_RECT: Rect2i = Rect2i(19, 21, 2, 1)
const GROUND_COLOR: Color = Color(0.45, 0.6, 0.35)
const PATH_COLOR: Color = Color(0.62, 0.62, 0.62)
const ENTRANCE_COLOR: Color = Color(0.3, 0.2, 0.1)
# Gelaende ueber die Welt hinaus, damit bei anderen Formaten keine Raender entstehen
const GROUND_MARGIN: float = 2000.0

@onready var _camera: Camera2D = $Camera2D
@onready var _buildings: Node2D = $Buildings
@onready var _info_label: Label = $Hud/InfoLabel


func _ready() -> void:
  _camera.position = Vector2(WORLD_CELLS * ParkBuilding.CELL_SIZE) / 2.0
  for child: Node in _buildings.get_children():
    var building: ParkBuilding = child as ParkBuilding
    building.building_selected.connect(_on_building_selected)


func _draw() -> void:
  var world: Rect2 = Rect2(Vector2.ZERO, Vector2(WORLD_CELLS * ParkBuilding.CELL_SIZE))
  draw_rect(world.grow(GROUND_MARGIN), GROUND_COLOR)
  for path_rect: Rect2i in PATH_RECTS:
    draw_rect(_cells_to_rect(path_rect), PATH_COLOR)
  var entrance: Rect2 = _cells_to_rect(ENTRANCE_RECT)
  draw_rect(entrance, ENTRANCE_COLOR)
  draw_string(ThemeDB.fallback_font, Vector2(entrance.position.x, entrance.end.y - 10.0),
      "Eingang", HORIZONTAL_ALIGNMENT_CENTER, entrance.size.x, 16)


func _cells_to_rect(cells: Rect2i) -> Rect2:
  return Rect2(
      Vector2(cells.position * ParkBuilding.CELL_SIZE),
      Vector2(cells.size * ParkBuilding.CELL_SIZE))


func _on_building_selected(building: ParkBuilding) -> void:
  _info_label.text = "%s: %s" % [building.name, building.get_status_text()]
