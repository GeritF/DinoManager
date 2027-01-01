class_name BuildingView
extends CanvasLayer
## Gemeinsame Ansicht der Gebaeude: Kopfzeile, Mitarbeiter, Taetigkeiten und Gebaeudebereich.
## Die Regeln stehen im StaffManager, die Ansicht zeigt nur an und meldet Eingaben weiter.

const TOUCH_SIZE: Vector2 = Vector2(96, 96)
const COLUMNS: String = "Margin/Window/Layout/Columns/"

var _staff: StaffManager
var _definition: BuildingDefinition
var _selected: Employee

@onready var _title_label: Label = $Margin/Window/Layout/Header/TitleLabel
@onready var _close_button: Button = $Margin/Window/Layout/Header/CloseButton
@onready var _staff_column: Node = get_node(COLUMNS + "EmployeePanel/Scroll/List")
@onready var _assigned_heading: Label = _staff_column.get_node("AssignedHeading")
@onready var _assigned_list: VBoxContainer = _staff_column.get_node("AssignedList")
@onready var _free_list: VBoxContainer = _staff_column.get_node("FreeList")
@onready var _task_list: VBoxContainer = get_node(COLUMNS + "ActivityPanel/Scroll/List/TaskList")


func _ready() -> void:
  hide()
  _close_button.pressed.connect(close)


func _notification(what: int) -> void:
  # Zurueck-Taste bzw. Zurueck-Geste unter Android
  if what == NOTIFICATION_WM_GO_BACK_REQUEST and visible:
    close()


func _unhandled_input(event: InputEvent) -> void:
  if visible and event.is_action_pressed("ui_cancel"):
    close()
    get_viewport().set_input_as_handled()


func open(building: ParkBuilding, staff: StaffManager) -> void:
  _staff = staff
  _definition = building.definition
  _selected = null
  _title_label.text = "%s, %s" % [building.get_title(), building.get_status_text()]
  _refresh()
  # Zurueck soll die Ansicht schliessen und nicht das Spiel beenden
  get_tree().quit_on_go_back = false
  show()


func close() -> void:
  hide()
  # Verzoegert, weil die Engine den Wert erst nach der Benachrichtigung auswertet
  get_tree().set_deferred("quit_on_go_back", true)


func _refresh() -> void:
  for list: VBoxContainer in [_assigned_list, _free_list, _task_list]:
    for child: Node in list.get_children():
      list.remove_child(child)
      child.queue_free()

  var assigned: Array[Employee] = _staff.get_employees_of(_definition)
  _assigned_heading.text = "Zugewiesen: %d, Personalbindung: %d" % [
      assigned.size(), _definition.staff_requirement]
  for employee: Employee in assigned:
    _assigned_list.add_child(_create_assigned_row(employee))
  if assigned.is_empty():
    _assigned_list.add_child(_create_label("Noch keine"))

  var free: Array[Employee] = _staff.get_employees_of(null)
  for employee: Employee in free:
    _free_list.add_child(_create_row(
        _create_label(employee.display_name), _create_button("Zuweisen", _assign.bind(employee))))
  if free.is_empty():
    _free_list.add_child(_create_label("Noch keine"))

  _fill_tasks()


func _create_assigned_row(employee: Employee) -> HBoxContainer:
  var text: String = employee.display_name
  if _staff.is_bound(employee):
    text += " (gebunden)"
  if not _definition.tasks.is_empty():
    text += "\n" + (employee.task if not employee.task.is_empty() else "Keine Tätigkeit")
  # Auswaehlen lohnt sich nur, wenn es Taetigkeiten gibt
  var main: Control
  if _definition.tasks.is_empty():
    main = _create_label(text)
  else:
    var select: Button = _create_button(text, _select.bind(employee))
    select.toggle_mode = true
    select.button_pressed = employee == _selected
    main = select
  var release: Button = _create_button("Freigeben", _release.bind(employee))
  release.disabled = _staff.is_bound(employee)
  return _create_row(main, release)


func _fill_tasks() -> void:
  if _definition.tasks.is_empty():
    _task_list.add_child(_create_label("Noch keine festgelegt"))
    return
  if _selected == null:
    _task_list.add_child(_create_label("Links einen Mitarbeiter antippen"))
    return

  var locked: bool = not _staff.can_change_task(_selected)
  if locked:
    _task_list.add_child(_create_label(
        "%s ist für die Personalbindung gebunden." % _selected.display_name))
  var options: PackedStringArray = _definition.tasks.duplicate()
  options.append("")
  for task: String in options:
    var label: String = task if not task.is_empty() else "Keine Tätigkeit"
    var button: Button = _create_button(label, _choose_task.bind(task))
    button.toggle_mode = true
    button.button_pressed = task == _selected.task
    button.disabled = locked
    _task_list.add_child(button)


func _create_row(main: Control, action: Button) -> HBoxContainer:
  var row: HBoxContainer = HBoxContainer.new()
  main.size_flags_horizontal = Control.SIZE_EXPAND_FILL
  row.add_child(main)
  row.add_child(action)
  return row


func _create_button(text: String, on_pressed: Callable) -> Button:
  var button: Button = Button.new()
  button.text = text
  button.custom_minimum_size = TOUCH_SIZE
  # PASS, damit Wischen auf der Schaltflaeche die Liste verschiebt
  button.mouse_filter = Control.MOUSE_FILTER_PASS
  button.pressed.connect(on_pressed)
  return button


func _create_label(text: String) -> Label:
  var label: Label = Label.new()
  label.text = text
  label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
  return label


# Neu aufgebaut wird verzoegert, weil dabei die gedrueckte Schaltflaeche entfernt wird
func _select(employee: Employee) -> void:
  _selected = employee
  _refresh.call_deferred()


func _assign(employee: Employee) -> void:
  _staff.assign(employee, _definition)
  _select(employee)


func _release(employee: Employee) -> void:
  _staff.release(employee)
  _select(null if _selected == employee else _selected)


func _choose_task(task: String) -> void:
  _staff.set_task(_selected, task)
  _refresh.call_deferred()
