# Spec Delta

## MODIFIED Requirements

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
