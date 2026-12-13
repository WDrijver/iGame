# MEMORY.md: iGame (Apollo fork) working facts

Facts that change; rules are in CLAUDE.md, plans in ROADMAP.md. Started
2026-12-12 at the import into Apollo Projects; there was no CLAUDE.md,
AGENTS.md or old local Claude memory for this repository.

## State (2026-12-12)

- The fork's `develop` is identical to upstream `develop` (last commit
  2023-01-30, "Sync from master"): no Apollo changes on the fork yet.
- Upstream `master` has moved on (MorphOS scanning fix 2025-06, an
  optimisation round 2026-05, README update 2026-11-25).
- Willem contributed the Execute tooltype fix upstream (2.2.x changelog).

## State (2026-12-13)

- `master` and `apollo` = upstream `master` 2fdf765 (2025-11-25).
- A trial build of upstream `master` with ApolloCrossDev stopped only at
  the missing `flexcat` (it generates `src/iGame_strings.h` and the
  catalogs).
- R10 facts: Zune (muimaster 21.83) instead of MUI; guigfx.library and
  render.library are not on R10; `C:WHDLoad` on the R10 card is
  WHDLoadWrapper, so games start through it.
