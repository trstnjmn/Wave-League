class_name WlRadioSelect
extends VBoxContainer
## Exklusive Auswahl als gestapelter Button-Stack im Blueprint-Stil
## (gleicher Look wie die Modus-Karten in mode_select.gd): jede Option ist
## ein WlButton, die aktive Option bekommt den Cyan-Akzent mit gefuellter
## Umrandung. Ersetzt die frueheren OptionButton-Dropdowns.
##
## Gamepad/Console-Navigation (Klassiker): D-Pad/Stick wandert den Stack
## entlang, A (ui_accept) waehlt die fokussierte Option, der Fokus-Relais-
## Container leitet grab_focus() zur aktiven Option weiter.

## Feuert, wenn der Nutzer eine Option bestaetigt hat (nicht bei
## programmatischem select(), analog zu OptionButton.item_selected).
signal option_selected(index: int)

var _labels: Array[String] = []
var _selected: int = 0
var _buttons: Array[WlButton] = []


## Aktive Option (-1, wenn noch keine Optionen gesetzt sind).
var selected: int:
	get:
		return _selected


func _init() -> void:
	add_theme_constant_override("separation", 4)
	focus_mode = Control.FOCUS_ALL
	focus_entered.connect(_on_container_focused)


func get_option_count() -> int:
	return _labels.size()


## Setzt die Optionen (uebersetzte Labels) neu. Bei geaenderter Anzahl wird
## der Stack neu gebaut, sonst nur neu beschriftet. selected_index < 0 laesst
## die aktuelle Auswahl stehen.
func set_options(labels: Array[String], selected_index: int = -1) -> void:
	_labels.assign(labels)
	if _buttons.size() != labels.size():
		_rebuild_buttons()
	for index: int in range(_buttons.size()):
		_buttons[index].text = _labels[index]
	if selected_index >= 0:
		select(selected_index)
	else:
		_refresh()


## Aktualisiert nur die Texte; Auswahl und Anzahl bleiben erhalten.
func set_labels(labels: Array[String]) -> void:
	set_options(labels, _selected)


func set_item_text(index: int, text: String) -> void:
	if index >= 0 and index < _labels.size():
		_labels[index] = text
		_buttons[index].text = text


func get_item_text(index: int) -> String:
	if index >= 0 and index < _labels.size():
		return _labels[index]
	return ""


## Setzt die Auswahl programmatisch ohne Signal (wie OptionButton.select()).
func select(index: int) -> void:
	if _labels.is_empty():
		_selected = -1
	else:
		_selected = clampi(index, 0, _labels.size() - 1)
	_refresh()


func _rebuild_buttons() -> void:
	for button: WlButton in _buttons:
		button.queue_free()
	_buttons.clear()
	for index: int in range(_labels.size()):
		var button: WlButton = WlButton.new()
		button.name = "Option%d" % index
		button.text = _labels[index]
		button.custom_minimum_size = Vector2(0.0, 34.0)
		button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		button.focus_mode = Control.FOCUS_ALL
		button.pressed.connect(_on_option_pressed.bind(index))
		add_child(button)
		_buttons.append(button)


func _on_option_pressed(index: int) -> void:
	select(index)
	option_selected.emit(index)


## Der Container ist nur Fokus-Relais: geht Fokus auf ihn (z. B. grab_focus()
## von aussen oder D-Pad von einem Nachbarn-Steuerorgan), springt der Fokus
## sofort zur aktiven Option.
func _on_container_focused() -> void:
	if _buttons.is_empty():
		return
	var target: WlButton = _buttons[clampi(_selected, 0, _buttons.size() - 1)]
	if is_instance_valid(target):
		target.grab_focus()


func _refresh() -> void:
	for index: int in range(_buttons.size()):
		var active: bool = index == _selected
		_buttons[index].accent = WlPalette.CYAN if active else WlPalette.TEXT_MUTED
		_buttons[index].selected = active