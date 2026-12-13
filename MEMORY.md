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

## Build and DEV facts (2026-12-13)

- Build: ApolloCrossDev GCC-6.50-Dev on the PATH, `make` (apollo.mk:
  CPU=080, MUI_INC=apollo/include, FlexCat 2.19 from ApolloCrossDev).
- NDK 3.2 with GCC 6.5: `HOOKFUNC` is `unsigned long (*)()` but
  `h_Entry` is `ULONG (*)()` with `ULONG` = `unsigned int`: every SDI
  `MakeHook` warned; `__saveds` warns without `-fbaserel`. Both fixed in
  the apollo/include SDI copies only.
- Pointer tag values in `set()`/`nnset()` need a `(ULONG)` cast with the
  NDK inline varargs (they fill a ULONG array).
- iGame launches a slave through the game drawer's icon (SLAVE tooltype)
  and Execute()s its default tool; with no WHDLoad.ori the wrapper fails
  silently (times_played still counts).
- On DEV, rxnet input menus: an absolute `move` does not highlight a menu
  item; use small `rel` moves after `down right`.
- Test games on DEV (2026-12-13): SYS:Personal/Games/{Dune2,PacMania,Speedball2},
  from the NAS (SD-Card/Games, SD-Card/Personal/Games).
