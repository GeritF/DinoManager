class_name ParkBuilding
extends Button
## Anklickbarer Platzhalter fuer ein Gebaeude in der Parkuebersicht.

signal building_selected(building: ParkBuilding)

const CELL_SIZE: int = 32
const LOCKED_COLOR: Color = Color(0.4, 0.4, 0.4)
const FONT_SIZE: int = 18
const BORDER_WIDTH: int = 3

@export var definition: BuildingDefinition

var level: int = 1


func _ready() -> void:
  level = definition.start_level
  position = Vector2(definition.cell_rect.position * CELL_SIZE)
  size = Vector2(definition.cell_rect.size * CELL_SIZE)
  pressed.connect(_on_pressed)
  _update_appearance()


func is_locked() -> bool:
  return level == 0


func get_title() -> String:
  # Trennungen der Gebaeudebeschriftung ("Pflege-\nstation") entfernen
  return definition.display_name.replace("-\n", "")


func get_status_text() -> String:
  return "Gesperrt" if is_locked() else "Stufe %d" % level


func _update_appearance() -> void:
  var base: Color = LOCKED_COLOR if is_locked() else definition.color
  text = "%s\n%s" % [definition.display_name, get_status_text()]
  add_theme_font_size_override("font_size", FONT_SIZE)
  add_theme_stylebox_override("normal", _create_style(base, Color.BLACK))
  add_theme_stylebox_override("hover", _create_style(base.lightened(0.15), Color.WHITE))
  add_theme_stylebox_override("pressed", _create_style(base.darkened(0.15), Color.WHITE))
  add_theme_stylebox_override("focus", StyleBoxEmpty.new())


func _create_style(fill: Color, border: Color) -> StyleBoxFlat:
  var style: StyleBoxFlat = StyleBoxFlat.new()
  style.bg_color = fill
  style.border_color = border
  style.set_border_width_all(BORDER_WIDTH)
  return style


func _on_pressed() -> void:
  building_selected.emit(self)
