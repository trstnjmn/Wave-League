class_name UiStyle
extends RefCounted
## Zentrale UI-Richtlinie: Mitte-90er Wave-Race-64-Arcade-Look für alle Menüs.
## Theme-Komponenten lesen diesen Schalter; HUD-Datenreadouts bleiben bewusst
## bei ihrer Blueprint-Kodierung.

static var arcade_ui: bool = true

static func is_arcade() -> bool:
	return arcade_ui
