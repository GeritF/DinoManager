class_name MessageOverlay
extends CanvasLayer
## Zeigt Spielmeldungen ueber der Parkuebersicht und blendet sie nach einer Dauer aus.

enum MessageType { INFO, SUCCESS, WARNING }

const MAX_VISIBLE: int = 3
const FADE_DURATION: float = 0.3
const BACKGROUND_COLOR: Color = Color(0, 0, 0, 0.75)
const TYPE_COLORS: Dictionary[MessageType, Color] = {
  MessageType.INFO: Color(0.4, 0.7, 1.0),
  MessageType.SUCCESS: Color(0.45, 0.85, 0.45),
  MessageType.WARNING: Color(1.0, 0.65, 0.2),
}

@export var default_duration: float = 3.0

var _queue: Array[Dictionary] = []

@onready var _list: VBoxContainer = $Margin/MessageList


## Zeigt eine Meldung an; ohne Angabe einer Dauer gilt default_duration.
## Sind bereits MAX_VISIBLE Meldungen sichtbar, wartet sie in der Warteschlange.
func show_message(
    text: String,
    type: MessageType = MessageType.INFO,
    duration: float = 0.0) -> void:
  _queue.append({
    "text": text,
    "type": type,
    "duration": duration if duration > 0.0 else default_duration,
  })
  _show_next()


func _show_next() -> void:
  if _queue.is_empty() or _list.get_child_count() >= MAX_VISIBLE:
    return
  var message: Dictionary = _queue.pop_front()
  var panel: PanelContainer = _create_panel(message["text"], message["type"])
  _list.add_child(panel)
  var tween: Tween = panel.create_tween()
  tween.tween_interval(message["duration"])
  tween.tween_property(panel, "modulate:a", 0.0, FADE_DURATION)
  tween.tween_callback(_remove_message.bind(panel))


func _create_panel(text: String, type: MessageType) -> PanelContainer:
  var style: StyleBoxFlat = StyleBoxFlat.new()
  style.bg_color = BACKGROUND_COLOR
  style.border_color = TYPE_COLORS[type]
  style.border_width_left = 6
  style.content_margin_left = 18.0
  style.content_margin_right = 12.0
  style.content_margin_top = 8.0
  style.content_margin_bottom = 8.0

  var label: Label = Label.new()
  label.text = text
  label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART

  # Meldungen duerfen Klicks auf die Parkuebersicht nicht abfangen
  var panel: PanelContainer = PanelContainer.new()
  panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
  panel.add_theme_stylebox_override("panel", style)
  panel.add_child(label)
  return panel


func _remove_message(panel: PanelContainer) -> void:
  _list.remove_child(panel)
  panel.queue_free()
  _show_next()
