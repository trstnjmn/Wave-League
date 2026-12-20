class_name MenuNavigation
extends RefCounted
## Gemeinsame Navigation für alle Menüs: Back-Ziel, Fokusabgabe und erster
## Fokus. Menüs registrieren ihr Ziel einmal; Eingabe und Übergänge rufen die
## Helfer auf. Kein neues Layer, keine Signale ausser den bestehenden.

static var _back_targets: Dictionary = {}


static func register(menu: Node, back_target: Callable) -> void:
	if menu == null or not back_target.is_valid():
		return
	_back_targets[menu.get_instance_id()] = back_target


static func has_target(menu: Node) -> bool:
	return menu != null and _back_targets.has(menu.get_instance_id())


static func back(menu: Node) -> void:
	if menu == null:
		return
	var target: Variant = _back_targets.get(menu.get_instance_id(), null)
	if target is Callable and (target as Callable).is_valid():
		(target as Callable).call()


static func release_focus(menu: Node) -> void:
	if menu == null:
		return
	var viewport: Viewport = menu.get_viewport()
	if viewport == null:
		return
	var owner: Control = viewport.gui_get_focus_owner()
	if owner != null and menu.is_ancestor_of(owner):
		owner.release_focus()


static func grab_first(menu: Node) -> void:
	if menu == null:
		return
	for node: Node in menu.find_children("*", "Control", true, false):
		var control: Control = node as Control
		if control != null and control.focus_mode != Control.FOCUS_NONE and control.is_visible_in_tree():
			control.grab_focus()
			return
