# Sprite Pipeline

Use this layout for game art:

- `assets/aseprite/`: editable `.aseprite` or `.ase` source files.
- `assets/sprites/characters/`: exported character PNG/SVG sprites.
- `assets/sprites/enemies/`: exported enemy PNG/SVG sprites.
- `assets/sprites/ui/`: exported UI icons.
- `assets/licenses/`: license notes for every third-party asset.

## Recommended First Real Sprites

Start small:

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

When replacing current placeholders, keep the existing file names first. For
example, replace `assets/sprites/characters/body_a.svg` with
`assets/sprites/characters/body_a.png`, then update script preloads that point
to `body_a.svg`.
