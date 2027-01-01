class_name Hud
extends CanvasLayer
## HUD: Statusanzeigen und Infofeld ueber der Parkuebersicht, unabhaengig von der Kamera.

@onready var _info_label: Label = $Margin/Layout/InfoPanel/InfoLabel


func set_info_text(text: String) -> void:
  _info_label.text = text
