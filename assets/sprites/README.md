# Sprite Pipeline

Use this layout for game art:

- `assets/aseprite/`: editable `.aseprite` or `.ase` source files.
- `assets/sprites/characters/`: exported character PNG/SVG sprites.
- `assets/sprites/enemies/`: exported enemy PNG/SVG sprites.
- `assets/sprites/ui/`: exported UI icons.
- `assets/licenses/`: license notes for every third-party asset.

## Recommended First Real Sprites

For the MVP, start with a selectable character rather than layered
customization. Current character assets:

- `assets/sprites/characters/fighter2_idle_sheet.png`: copied source sheet.
- `assets/sprites/characters/fighter2_idle_preview.png`: first 32x32 frame used
  in the character selection screen.

To add another selectable character, start small:

1. One base chibi body sprite, 96x96 PNG.
2. Three hair overlays, same canvas size.
3. Three outfit overlays, same canvas size.
4. Three simple enemy sprites, same canvas size.

Keeping every layer the same canvas size means the customizer can stack them
without manual offsets.

## Aseprite Export

Create or edit a source file in `assets/aseprite/`, then export PNG layers to
the matching `assets/sprites/` folder. Use nearest-neighbor/pixel-perfect export
settings and avoid scaling inside the source asset.

Add the cropped preview PNG to `assets/sprites/characters/`, then register its
key in `scripts/models/character_customization.gd` and its texture in
`scripts/ui/character_customizer.gd`, `scripts/ui/main_game.gd`, and
`scripts/ui/encounter_view.gd`.
