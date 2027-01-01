class_name SafeAreaContainer
extends MarginContainer
## Haelt Abstand zum Bildschirmrand, unter Android auch zu Kameraaussparung und Systemleisten.

@export var base_margin: int = 16


func _ready() -> void:
  get_viewport().size_changed.connect(_update_margins)
  _update_margins()


func _update_margins() -> void:
  var insets: Vector4 = _get_safe_area_insets()
  add_theme_constant_override("margin_left", base_margin + ceili(insets.x))
  add_theme_constant_override("margin_top", base_margin + ceili(insets.y))
  add_theme_constant_override("margin_right", base_margin + ceili(insets.z))
  add_theme_constant_override("margin_bottom", base_margin + ceili(insets.w))


## Zusaetzliche Raender (links, oben, rechts, unten) fuer Kameraaussparung und Systemleisten.
func _get_safe_area_insets() -> Vector4:
  # Nur Android: am Desktop bezieht sich die Safe Area auf den Monitor, nicht auf das Fenster
  if not OS.has_feature("android"):
    return Vector4.ZERO
  var window_size: Vector2 = Vector2(get_window().size)
  var safe_area: Rect2 = Rect2(DisplayServer.get_display_safe_area())
  # Physische Pixel in Canvas-Einheiten umrechnen
  var factor: Vector2 = get_viewport().get_visible_rect().size / window_size
  var near: Vector2 = safe_area.position.max(Vector2.ZERO) * factor
  var far: Vector2 = (window_size - safe_area.end).max(Vector2.ZERO) * factor
  return Vector4(near.x, near.y, far.x, far.y)
