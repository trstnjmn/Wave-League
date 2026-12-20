class_name InputRemapPanel
extends VBoxContainer
## Freies Remapping pro Geraet: Tastatur/Maus und vier Controller-Slots.
## Button anklicken bzw. per A bestaetigen, dann Eingabe druecken; B/Esc bricht ab.

const ACTIONS: PackedStringArray = [
	"steer_left", "steer_right", "throttle", "brake_reverse",
	"jump", "boost", "ball_cam_toggle", "roll_air",
	"air_roll_left", "air_roll_right", "yaw_left", "yaw_right",
	"air_pitch_up", "air_pitch_down"
]
const LABEL_KEYS: PackedStringArray = [
	"options.key.steer_left", "options.key.steer_right", "options.key.throttle",
	"options.key.brake_reverse", "options.key.jump", "options.key.boost",
	"options.key.ball_cam_toggle", "options.key.roll_air",
	"options.key.air_roll_left", "options.key.air_roll_right",
	"options.key.yaw_left", "options.key.yaw_right",
	"options.key.air_pitch_up", "options.key.air_pitch_down"
]
const AXIS_THRESHOLD: float = 0.55

var _settings: MatchSettings
var _tabs: TabContainer
var _slot_select: WlRadioSelect
var _name_edit: LineEdit
var _warning: Label
var _buttons: Dictionary = {}
var _row_labels: Dictionary = {}
var _capturing_action: String = ""
var _capturing_device: int = -1
var _capturing_slot: int = 0


func is_capturing() -> bool:
	return not _capturing_action.is_empty()


func setup(settings: MatchSettings) -> void:
	_settings = settings
	if not is_node_ready():
		await ready
	_refresh()


func _ready() -> void:
	add_theme_constant_override("separation", 6)
	_build()
	_refresh()


func _build() -> void:
	_tabs = TabContainer.new()
	_tabs.name = "InputDeviceTabs"
	_tabs.size_flags_vertical = Control.SIZE_EXPAND_FILL
	add_child(_tabs)

	var desktop: VBoxContainer = VBoxContainer.new()
	desktop.name = "DesktopProfile"
	desktop.add_theme_constant_override("separation", 6)
	_tabs.add_child(desktop)
	_build_rows(desktop, MatchSettings.DEVICE_KEY, 0, "options.input.keyboard")

	var controller: VBoxContainer = VBoxContainer.new()
	controller.name = "ControllerProfile"
	controller.add_theme_constant_override("separation", 6)
	_tabs.add_child(controller)

	var slot_row: HBoxContainer = HBoxContainer.new()
	slot_row.add_theme_constant_override("separation", 10)
	controller.add_child(slot_row)
	var slot_label: Label = _make_label("options.input.slot")
	slot_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	slot_row.add_child(slot_label)
	_slot_select = WlRadioSelect.new()
	_slot_select.name = "ControllerSlot"
	var slot_labels: Array[String] = []
	for slot: int in range(MatchSettings.CONTROLLER_SLOT_COUNT):
		slot_labels.append("P%d" % (slot + 1))
	_slot_select.set_options(slot_labels)
	_slot_select.option_selected.connect(_on_slot_selected)
	slot_row.add_child(_slot_select)

	_name_edit = LineEdit.new()
	_name_edit.name = "PlayerName"
	_name_edit.custom_minimum_size = Vector2(160.0, 0.0)
	_name_edit.max_length = 24
	_name_edit.placeholder_text = WlI18n.t("options.input.name_placeholder")
	_name_edit.text_submitted.connect(_on_name_submitted)
	_name_edit.focus_exited.connect(_on_name_focus_exit)
	slot_row.add_child(_name_edit)

	_build_rows(controller, MatchSettings.DEVICE_JOY_BUTTON, 0, "options.input.controller")

	_warning = _make_label("options.input.conflict")
	_warning.add_theme_color_override("font_color", WlPalette.ORANGE)
	_warning.visible = false
	add_child(_warning)


func _build_rows(parent: VBoxContainer, device: int, slot: int, title_key: String) -> void:
	var title: Label = _make_label(title_key)
	parent.add_child(title)
	for index: int in range(ACTIONS.size()):
		var action: String = ACTIONS[index]
		var row: HBoxContainer = HBoxContainer.new()
		row.add_theme_constant_override("separation", 10)
		var label: Label = _make_label(LABEL_KEYS[index])
		label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		row.add_child(label)
		var button: WlButton = WlButton.new()
		button.name = "Remap%s%d" % [action, device]
		button.custom_minimum_size = Vector2(150.0, 34.0)
		button.pressed.connect(_begin_capture.bind(device, slot, action))
		row.add_child(button)
		parent.add_child(row)
		_buttons[Vector3i(device, slot, index)] = button
		_row_labels[Vector3i(device, slot, index)] = label


func _make_label(key: String) -> Label:
	var label: Label = Label.new()
	label.text = WlI18n.t(key)
	label.add_theme_font_override("font", WlType.font_mono())
	label.add_theme_font_size_override("font_size", WlType.SIZE_CAPTION)
	label.add_theme_color_override("font_color", WlPalette.TEXT)
	return label


func _on_slot_selected(index: int) -> void:
	_refresh()


func _on_name_submitted(new_text: String) -> void:
	if _settings == null or _slot_select == null:
		return
	_settings.set_player_name(_slot_select.selected, new_text)
	_refresh()


func _on_name_focus_exit() -> void:
	if _settings == null or _slot_select == null or _name_edit == null:
		return
	var selected: int = _slot_select.selected
	if _name_edit.text != _settings.get_player_name(selected):
		_settings.set_player_name(selected, _name_edit.text)
	_refresh()


func _input(event: InputEvent) -> void:
	if _capturing_action.is_empty() or _settings == null:
		return
	if event.is_action_pressed("ui_cancel"):
		_cancel_capture()
		get_viewport().set_input_as_handled()
		return
	var descriptor: Dictionary = {}
	if event is InputEventKey:
		var key: InputEventKey = event as InputEventKey
		if key.pressed and key.physical_keycode != 0:
			descriptor = {
				"type": MatchSettings.DEVICE_KEY, "code": key.physical_keycode, "sign": 0.0
			}
	elif event is InputEventMouseButton:
		var mouse: InputEventMouseButton = event as InputEventMouseButton
		if mouse.pressed:
			descriptor = {
				"type": MatchSettings.DEVICE_MOUSE, "code": mouse.button_index, "sign": 0.0
			}
	elif event is InputEventJoypadButton:
		var pad_button: InputEventJoypadButton = event as InputEventJoypadButton
		if pad_button.pressed:
			descriptor = {
				"type": MatchSettings.DEVICE_JOY_BUTTON,
				"code": pad_button.button_index, "sign": 0.0
			}
	elif event is InputEventJoypadMotion:
		var motion: InputEventJoypadMotion = event as InputEventJoypadMotion
		if absf(motion.axis_value) >= AXIS_THRESHOLD:
			descriptor = {
				"type": MatchSettings.DEVICE_JOY_AXIS,
				"code": motion.axis, "sign": signf(motion.axis_value)
			}
	if descriptor.is_empty():
		return
	var action: String = _capturing_action
	var conflict: String = _settings.binding_conflict(
		_capturing_device, _capturing_slot, action, descriptor
	)
	_settings.set_binding_descriptor(
		_capturing_device, _capturing_slot, action, descriptor
	)
	_capturing_action = ""
	_warning.text = (
		WlI18n.t("options.input.conflict_hint") % [
			WlI18n.t(LABEL_KEYS[ACTIONS.find(action)]), conflict
		] if not conflict.is_empty() else ""
	)
	_warning.visible = not conflict.is_empty()
	_refresh()
	get_viewport().set_input_as_handled()


func _cancel_capture() -> void:
	_capturing_action = ""
	_warning.visible = false
	_refresh()


func _begin_capture(device: int, slot: int, action: String) -> void:
	_capturing_device = device
	_capturing_slot = _slot_select.selected if (
		device == MatchSettings.DEVICE_JOY_BUTTON and _slot_select != null
	) else slot
	_capturing_action = action
	_warning.visible = false
	_refresh()


func refresh_localization() -> void:
	if not is_node_ready():
		return
	if _tabs != null:
		_tabs.set_tab_title(0, WlI18n.t("options.input.keyboard"))
		_tabs.set_tab_title(1, WlI18n.t("options.input.controller"))
	if _name_edit != null:
		_name_edit.placeholder_text = WlI18n.t("options.input.name_placeholder")
	for key: Variant in _row_labels.keys():
		var identity: Vector3i = key as Vector3i
		var label: Label = _row_labels[key] as Label
		label.text = WlI18n.t(LABEL_KEYS[identity.z])
	_warning.text = WlI18n.t("options.input.conflict")
	_refresh()


func _refresh() -> void:
	if _settings != null and _slot_select != null:
		for slot: int in range(MatchSettings.CONTROLLER_SLOT_COUNT):
			_slot_select.set_item_text(
				slot, "P%d · %s" % [slot + 1, _settings.get_player_name(slot)]
			)
		var selected: int = _slot_select.selected
		if _name_edit != null and not _name_edit.has_focus():
			_name_edit.text = _settings.get_player_name(selected)
	for key: Variant in _buttons.keys():
		var identity: Vector3i = key as Vector3i
		var button: Button = _buttons[key] as Button
		var action: String = ACTIONS[identity.z]
		if action == _capturing_action and identity.x == _capturing_device:
			button.text = WlI18n.t("options.key.capture")
			continue
		var slot: int = _slot_select.selected if (
			identity.x == MatchSettings.DEVICE_JOY_BUTTON and _slot_select != null
		) else identity.y
		var descriptor: Dictionary = _settings.get_binding_descriptor(
			identity.x, slot, action
		) if _settings != null else {}
		button.text = _label_for(descriptor)


func _label_for(descriptor: Dictionary) -> String:
	if descriptor.is_empty():
		return "—"
	var type_id: int = int(descriptor.get("type", -1))
	var code: int = int(descriptor.get("code", 0))
	match type_id:
		MatchSettings.DEVICE_KEY:
			return OS.get_keycode_string(code)
		MatchSettings.DEVICE_MOUSE:
			var keys: Array[String] = [
				"options.mouse.left", "options.mouse.right", "options.mouse.wheel"
			]
			return WlI18n.t(keys[clampi(code - 1, 0, keys.size() - 1)])
		MatchSettings.DEVICE_JOY_BUTTON:
			return WlI18n.t("options.pad.button") % code
		MatchSettings.DEVICE_JOY_AXIS:
			var sign_text: String = "+" if float(descriptor.get("sign", 0.0)) >= 0.0 else "-"
			return WlI18n.t("options.pad.axis") % [code, sign_text]
	return "—"
