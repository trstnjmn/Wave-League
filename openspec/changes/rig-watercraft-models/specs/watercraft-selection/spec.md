# Spec Delta

## ADDED Requirements

### Requirement: Animated preview riders
The selection preview MUST play the rigged rider idle tilt of all three rider models while it is rendering.

#### Scenario: Preview rigs animate
- **WHEN** the selection screen is open
- **THEN** all three preview riders animate their rider bone through the skeleton and bob on the water

#### Scenario: Preview animation stops with the viewport
- **WHEN** the selection screen closes
- **THEN** preview animation stops together with the preview viewport