# ui-shell Specification

## Purpose

Defines the player-facing interface: menu navigation, HUD, presentations overlays, localization, accessibility and camera options.

## Requirements

### Requirement: Menu navigation and focus hygiene
Menus MUST be operable with keyboard, mouse and gamepad while the tree is paused, and hidden menus MUST NOT keep a focused control.

#### Scenario: Pause menu stays usable
- **WHEN** the game is paused and the pause menu is shown
- **THEN** its buttons accept keyboard, mouse and gamepad input

#### Scenario: No ghost focus
- **WHEN** a menu is hidden
- **THEN** no control inside it keeps focus and gameplay input is not swallowed

### Requirement: Options screens
The options screens MUST expose audio, weather, time of day, gimmicks, graphics, camera, controller, update check and input remapping controls, organized into tabbed groups with only one group's controls visible at a time.

#### Scenario: Live weather change
- **WHEN** the player changes weather in the options screen
- **THEN** the running environment reflects the change without restarting the match

#### Scenario: Controller and camera values
- **WHEN** camera FOV, stiffness, look sensitivity or graphics quality is changed
- **THEN** the active camera and rendering settings update to the chosen values

#### Scenario: Tab switch
- **WHEN** the player switches to another options tab
- **THEN** only that group's controls are visible and interactable and the previous tab's controls are hidden

#### Scenario: Tab switch releases focus
- **WHEN** the player switches tabs while a control has focus
- **THEN** the hidden tab keeps no focused control and gameplay/menu input is not swallowed

### Requirement: HUD information
The HUD MUST show score, clock, a radar with arena, pads, ball and all participants, projected team markers and a weather icon, without any pad-count text caption.

#### Scenario: Radar shows all participants
- **GIVEN** four participants are active
- **WHEN** the HUD is updated
- **THEN** the radar and team markers include all four hulls

#### Scenario: No pad-count caption
- **WHEN** the radar is visible during a match
- **THEN** no `PADS x/y` or equivalent pad-count text label is shown
- **AND** active and cooling-down pads are still distinguishable on the radar

### Requirement: Countdown and goal overlays
Countdown MUST show only the countdown number, and a goal MUST show only the GOAL headline, the scoring team and a celebration.

#### Scenario: Countdown display
- **WHEN** the countdown ticks
- **THEN** the overlay shows a single number with no kickoff caption and hides at zero

#### Scenario: Goal display
- **WHEN** a goal is scored
- **THEN** the overlay shows the GOAL headline and scoring team, without extra text, rule banner or icon, and hides again afterwards

### Requirement: Startup cover and transitions
A startup cover MUST show the cover image with a start hint, and scene transitions MUST use a wave wipe that does not start half-covered.

#### Scenario: Cover dismissed by gamepad
- **WHEN** the player presses gamepad A on the cover
- **THEN** the cover disappears and the startup voice is cancelled

#### Scenario: Wipe uses real time
- **WHEN** a cover or uncover transition runs
- **THEN** the wipe starts at zero width (or full width for uncover) and its duration uses real time, not scaled time

### Requirement: Localization and accessibility
All interface text MUST be available in German and English with live refresh, and a font scale setting MUST enlarge UI text.

#### Scenario: Language switch
- **WHEN** the language is switched while a menu is open
- **THEN** all visible labels, including hardcoded section labels, update immediately

#### Scenario: Font scale
- **WHEN** the font scale is increased
- **THEN** menu and HUD text is rendered larger and persists

### Requirement: Camera presentation
The chase camera MUST scale FOV with speed, support a ball-cam toggle and MUST NOT spin the view when the watercraft flips.

#### Scenario: Ball-cam toggle
- **WHEN** the player toggles ball-cam
- **THEN** the camera switches between ball focus and heading focus

#### Scenario: Flip keeps view stable
- **WHEN** the watercraft performs a flip
- **THEN** the camera does not rotate with the flip

### Requirement: Training overlay
Training MUST show a control legend by default and allow toggling it off and back on.

#### Scenario: Legend toggle
- **WHEN** the player hides the training legend
- **THEN** it stays hidden until the player toggles it back on

### Requirement: Radar visibility option
The player MUST be able to disable the field overview in the options, and disabling it MUST hide only the radar.

#### Scenario: Live hide
- **WHEN** the player turns the field overview off in options during a match
- **THEN** the radar disappears while score, clock, team markers, weather icon and boost gauges remain

#### Scenario: Re-enable
- **WHEN** the player turns the field overview back on
- **THEN** the radar reappears with correct arena, pads, ball and participant markers

#### Scenario: No per-frame cost when hidden
- **WHEN** the field overview is hidden
- **THEN** the radar performs no geometry or label updates

### Requirement: Gamepad back navigation
Pressing gamepad B, Esc or the dedicated back action MUST close the options screen and return to the menu that opened it.

#### Scenario: B closes options from main menu
- **GIVEN** options were opened from the main menu
- **WHEN** the player presses gamepad B
- **THEN** options close and the main menu is shown and usable

#### Scenario: B closes options from pause
- **GIVEN** options were opened from the pause menu
- **WHEN** the player presses gamepad B
- **THEN** options close and the pause menu is shown with the game still paused

#### Scenario: Back does not discard unsaved changes
- **WHEN** the player closes options right after changing a value
- **THEN** the changed value is applied and persisted

### Requirement: Classic gamepad menu navigation
Every menu MUST be fully operable with a gamepad: D-pad/stick moves focus, A accepts, B goes back and LB/RB switches option tabs.

#### Scenario: LB and RB switch tabs
- **GIVEN** the options screen is open on a controller
- **WHEN** the player presses RB or LB
- **THEN** the next or previous tab becomes active, wrapping around at the ends

#### Scenario: Tab controls need no mouse
- **WHEN** a player switches tabs with the controller
- **THEN** focus moves into the newly shown group's controls and hidden groups keep no focus

#### Scenario: A and B keep their classic roles
- **WHEN** the player presses A on a focused control or B anywhere in the options
- **THEN** A activates the control and B returns to the calling menu

### Requirement: Options tabs match the design system
Tab headers MUST use the shared palette, fonts and frame styling instead of the engine's default tab appearance.

#### Scenario: Styled tab headers
- **WHEN** the options screen is shown
- **THEN** tab headers use the project's palette colors and fonts for selected, unselected and hovered states

### Requirement: Main menu start flow
The main menu MUST offer mode entries as the primary actions and MUST NOT contain a separate "Match starten" start button.

#### Scenario: No separate start button
- **WHEN** the main menu is shown
- **THEN** no "Match starten" control is present while resume, options and quit remain available

#### Scenario: Focus after removal
- **WHEN** the main menu is shown without the start button
- **THEN** the first mode entry can hold focus and keyboard/gamepad navigation still works

### Requirement: Vertical main menu actions
The main menu MUST list its actions as one vertical stack of equally sized buttons, without subtitle, mode caption or caption icon.

#### Scenario: Uniform button sizes
- **WHEN** the main menu is shown
- **THEN** Training, 1v1 vs. Bot, Multiplayer, Fortsetzen, Optionen and Beenden share the same minimum height and are stacked vertically

#### Scenario: No subtitle or caption
- **WHEN** the main menu is shown
- **THEN** no "Rocket League trifft Wave Race" subtitle, no "Modus wählen" label and no icon beside it is visible

### Requirement: Device-specific remapping UI
The Controls tab MUST let the player remap gameplay actions for the keyboard/mouse profile and for each of the four controller slots independently, using the classic capture flow.

#### Scenario: Keyboard and mouse capture
- **WHEN** the player starts capturing an action in the keyboard/mouse profile and presses a key, left/right mouse button or the wheel
- **THEN** that input is stored as the keyboard/mouse binding and the visible label updates

#### Scenario: Controller slot capture
- **WHEN** the player selects controller slot P3, starts capture and presses a joypad button or moves an axis
- **THEN** that input is stored only in slot 3's profile and the other slots are unchanged

#### Scenario: Conflict warning
- **WHEN** an input is already assigned to another action in the same profile
- **THEN** a localized warning is shown and the binding is still applied so both actions react

#### Scenario: Classic gamepad operation
- **WHEN** the remap panel is used with a gamepad
- **THEN** D-pad/stick moves focus, A starts capture, B cancels capture or returns, and all controls remain reachable

#### Scenario: Name a player slot
- **WHEN** the player edits the slot name field and confirms
- **THEN** the slot selector shows the new name for that controller profile

### Requirement: Controls tab scope
The Controls tab MUST contain only input-related settings and MUST NOT show a local-player count control.

#### Scenario: No local-player control
- **WHEN** the player opens the Controls tab
- **THEN** no "Lokale Spieler" option is visible there

#### Scenario: Player count remains available
- **WHEN** the player starts a multiplayer match
- **THEN** the multiplayer setup screen still offers the player-count control

### Requirement: Unified menu navigation model
All menus MUST use the same accept and back actions, the same focus highlighting and a documented back target, regardless of which screen opened them.

#### Scenario: Same accept action everywhere
- **GIVEN** any menu is visible
- **WHEN** the player uses the accept action with keyboard, mouse or gamepad
- **THEN** the currently highlighted control is activated

#### Scenario: Same back action everywhere
- **GIVEN** any menu is visible
- **WHEN** the player uses the back action
- **THEN** the menu closes and its documented back target becomes visible

#### Scenario: Consistent focus presentation
- **WHEN** focus moves between controls in any menu
- **THEN** the same highlight treatment is used and the focused control is visible

### Requirement: Mid-90s arcade UI
All menus and UI surfaces MUST use the shared mid-1990s Wave Race 64 arcade theme: sunset gradient, striped sun, palm silhouettes, chunky **rounded** panels/buttons with hard shadows, hot pink and yellow accents and CRT scanlines. Data readouts such as the radar and boost gauge keep their blueprint geometry.

#### Scenario: Focus highlight uses arcade accent
- **WHEN** a control receives focus or is selected in any menu
- **THEN** it uses the chunky hot-pink fill with yellow border and glow from the shared theme

#### Scenario: Shared styling everywhere
- **WHEN** any menu or overlay is shown
- **THEN** it inherits the same arcade theme components without per-screen style copies

#### Scenario: Rounded chunky frames
- **WHEN** any menu panel or button is drawn
- **THEN** it has rounded corners with a hard shadow and gradient fill, not an octagonal chamfer

#### Scenario: Arcade backdrop details
- **WHEN** a menu is shown
- **THEN** the backdrop shows the sunset gradient, striped sun, palm silhouettes, wave bands, checkerboard strip and scanlines

#### Scenario: Title and difficulty control
- **WHEN** the main menu is shown
- **THEN** the title is yellow with pink outline and the difficulty control is three colored segments, not a stock dropdown

#### Scenario: No year sticker
- **WHEN** the main menu is shown
- **THEN** no "1996" sticker or equivalent year badge is visible

### Requirement: Predictable menu transitions
Transitions between menus MUST be visually consistent and MUST NOT leave two menus visible or input-active at once.

#### Scenario: Overlapping screens
- **WHEN** a menu opens another menu
- **THEN** the previous menu is hidden and releases input and focus before the new one becomes active

#### Scenario: Locale refresh after navigation
- **WHEN** menus are navigated after a language switch
- **THEN** every newly shown screen uses the current language
