# ROADMAP.md: iGame (Apollo fork)

The progress tracker for the Apollo work on iGame. Keep it current.

## Status

- 2026-12-13: Willem decided the goal, the branch model, the 68080
  target upstream and the first-start repository (see Decisions). The
  fork's `master` and `apollo` are upstream `master` (2fdf765,
  2025-11-25, 164 commits after `develop`).

## Steps to the R10 release

- [x] 1. Fork and project files (2026-12-12).
- [x] 2. Branch model decided; `master` and `apollo` from upstream
      `master`, project files carried over to `apollo`.
- [ ] 3. flexcat on the Mac; the full upstream build passes.
- [ ] 4. 68080 target (`-m68080`, `iGame.080`), no warnings; offered
      upstream.
- [ ] 5. First run on DEV: scan a drawer with WHDLoad slaves, start a game
      through C:WHDLoad (the wrapper), quit back to iGame.
- [ ] 6. Fix what Zune shows (upstream PR for general MUI fixes).
- [ ] 7. Screenshots without guigfx/render: ship them or use iGame's
      fallback.
- [ ] 8. Default R10 settings: repository `A-GAMES:` (needs R10's
      default assigns, see Decisions).
- [ ] 9. Ship: ApolloSoftware title `Tools/iGame`, ship-list row,
      `ship_collect.py`, dock slot 7; dev card on DEV, cold boot.

## Later

- **Target exception (Willem):** proposed text for the hub
      instructions: "Exception, iGame: an upstream multi-platform program
      (68000-68060, MorphOS, AmigaOS 4). The fork keeps upstream's
      targets; Apollo work adds a 68080 build and is tested on the V4."

## Decisions

- 2026-12-12: joined Apollo Projects; one main repo, no satellites.
- 2026-12-13 (Willem): `master` follows upstream `master`; Apollo work
  on its own branch (`apollo`, default branch, holds the project files).
- 2026-12-13 (Willem): the 68080 target is offered upstream too.
- 2026-12-13 (Willem): on first start iGame scans `A-GAMES:`. R10 gets
  default assigns: `PERSONAL:` = `SYS:Personal`, and `A-GAMES:`,
  `A-VIDEO:`, `A-AUDIO:`, `A-DEMOS:`, `A-DOWNLOADS:`, `A-PICTURES:`,
  `A-OFFICE:` = `SYS:Personal/Games`, `Video`, `Audio`, `Demos`,
  `Downloads`, `Pictures`, `Office` (an R10 change, in ApolloOS-R10-Dev).
