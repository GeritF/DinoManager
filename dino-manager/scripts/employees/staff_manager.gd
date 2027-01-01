class_name StaffManager
extends RefCounted
## Verwaltet die Mitarbeiter und die Regeln fuer Zuweisung, Freigabe und Taetigkeiten.

var employees: Array[Employee] = []


func add_employee(employee_name: String) -> void:
  employees.append(Employee.new(employee_name))


## Mitarbeiter eines Gebaeudes; mit null die nicht zugewiesenen.
func get_employees_of(building: BuildingDefinition) -> Array[Employee]:
  var result: Array[Employee] = []
  for employee: Employee in employees:
    if employee.building == building:
      result.append(employee)
  return result


func count_on_task(building: BuildingDefinition, task: String) -> int:
  var count: int = 0
  for employee: Employee in get_employees_of(building):
    if employee.task == task:
      count += 1
  return count


## Gebundene Mitarbeiter werden fuer die Personalbindung benoetigt. Sie koennen nicht
## freigegeben werden (und spaeter nicht erkranken).
func is_bound(employee: Employee) -> bool:
  var building: BuildingDefinition = employee.building
  if building == null:
    return false
  if building.required_task.is_empty():
    return get_employees_of(building).size() <= building.staff_requirement
  return (employee.task == building.required_task
      and count_on_task(building, building.required_task) <= building.staff_requirement)


## Mit Pflichttaetigkeit sind gebundene Mitarbeiter auf diese festgelegt.
func can_change_task(employee: Employee) -> bool:
  if employee.building == null:
    return false
  return employee.building.required_task.is_empty() or not is_bound(employee)


func assign(employee: Employee, building: BuildingDefinition) -> void:
  # Vor einem Wechsel muss der Mitarbeiter freigegeben werden
  if employee.building != null:
    return
  # Solange die Personalbindung nicht erfuellt ist, wird die Pflichttaetigkeit vergeben
  var needed: bool = (
      count_on_task(building, building.required_task) < building.staff_requirement)
  employee.building = building
  employee.task = building.required_task if needed else ""


func release(employee: Employee) -> void:
  if employee.building == null or is_bound(employee):
    return
  employee.building = null
  employee.task = ""


## Waehlt eine Taetigkeit des Gebaeudes; leer = keine.
func set_task(employee: Employee, task: String) -> void:
  if not can_change_task(employee):
    return
  if task.is_empty() or employee.building.tasks.has(task):
    employee.task = task
