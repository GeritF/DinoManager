class_name BuildingDefinition
extends Resource
## Daten eines Gebaeudes: Anzeigename, Startstufe, Grundflaeche und Farbe.

@export_multiline var display_name: String = ""
@export var start_level: int = 1
## Grundflaeche in Rasterzellen (Position und Groesse).
@export var cell_rect: Rect2i = Rect2i(0, 0, 4, 4)
@export var color: Color = Color.SLATE_GRAY
