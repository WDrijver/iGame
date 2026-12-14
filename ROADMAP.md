# ROADMAP.md: iGame (Apollo fork)

The progress tracker for the Apollo work on iGame. Keep it current.

## Status

- 2026-12-14: "Total 0 games" fixed (iGame, not Zune): the GCC build
  links amiga.lib's `sprintf` (RawDoFmt: `%d` is 16 bits), so the count's
  high word was printed. Status line now via libnix `snprintf`; the
  WHDLoad tool type `$hex` value is printed with `%ld`. DEV: "Total 3
  games." Game start works since ApolloOS R10 v0.9.34.
- 2026-12-13 (later): iGame.080 runs on DEV with Zune; scan works.
  Open: game start (WHDLoad blocker), status line says "Total 0 games"
  after a scan (Zune or iGame, to check), capture-card still.
- 2026-12-13: Willem decided the goal, the branch model, the 68080
  target upstream and the first-start repository (see Decisions). The
  fork's `master` and `apollo` are upstream `master` (2fdf765,
  2025-11-25, 164 commits after `develop`).

## Steps to the R10 release

- [x] 1. Fork and project files (2026-12-12).
- [x] 2. Branch model decided; `master` and `apollo` from upstream
      `master`, project files carried over to `apollo`.
- [x] 3. FlexCat: ApolloCrossDev's own (`~/ApolloCrossDev/Tools/ApolloOS/bin/flexcat`
      2.19, built by R10 `make tools`); `apollo/apollo.mk` finds it.
- [x] 4. 68080 target: GCC Makefile builds all 11 sources, `make` gives
      `iGame.080`, 0 warnings (also CPU=000/030/040/060). PR #3 (2026-12-13).
      Upstream offer (branch `gcc-68080-target`, local) after step 5.
- [ ] 5. First run on DEV: scan A-GAMES: **done** (2026-12-13: Dune 2,
      Pac Mania, Speedball 2 found); start a game through C:WHDLoad (the
      wrapper), quit back to iGame: **blocked** until ApolloSoftware#131
      (WHDLoad 20.1 + wrapper StartupScript for R10) is merged and collected.
- [ ] 6. Fix what Zune shows (upstream PR for general MUI fixes).
- [ ] 7. Screenshots without guigfx/render: ship them or use iGame's
      fallback.
- [ ] 8. Default R10 settings: repository `A-GAMES:` in
      `apollo/dist/repos.prefs` (PR #3); R10 assigns in ApolloOS-R10-Dev#47,
      TextEditor.mcc 15.45 in ApolloOS-R10-Dev#48.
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
