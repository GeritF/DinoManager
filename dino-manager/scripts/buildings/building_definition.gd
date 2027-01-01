class_name BuildingDefinition
extends Resource
## Daten eines Gebaeudes: Anzeigename, Startstufe, Grundflaeche und Farbe.

@export_multiline var display_name: String = ""
@export var start_level: int = 1
## Grundflaeche in Rasterzellen (Position und Groesse).
@export var cell_rect: Rect2i = Rect2i(0, 0, 4, 4)
@export var color: Color = Color.SLATE_GRAY
## Ob beim Antippen die gemeinsame Gebaeudeansicht geoeffnet wird.
@export var has_building_view: bool = true
## Personalbindung: Mindestanzahl Mitarbeiter (vorerst nur Stufe 1).
@export var staff_requirement: int = 0
## Taetigkeiten, die in diesem Gebaeude gewaehlt werden koennen.
@export var tasks: PackedStringArray = PackedStringArray()
## Taetigkeit, mit der die Personalbindung erfuellt wird; leer = keine.
@export var required_task: String = ""
