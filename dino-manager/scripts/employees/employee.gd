class_name Employee
extends RefCounted
## Daten eines Mitarbeiters.

var display_name: String
## Gebaeude, dem der Mitarbeiter zugewiesen ist; null = frei.
var building: BuildingDefinition = null
## Ausgewaehlte Taetigkeit; leer = keine.
var task: String = ""


func _init(employee_name: String) -> void:
  display_name = employee_name
