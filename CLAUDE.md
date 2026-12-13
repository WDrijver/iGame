# iGame (Apollo fork) — project notes

This project is part of **Apollo Projects**: the central project
instructions (knowledge base first, lessons back to it, toolchain
ApolloCrossDev, the test devices, work style) apply here. This file holds
only what is specific to this fork.

Read at the start of every session: `ROADMAP.md` (status, open items,
decisions) and `MEMORY.md` (working facts).

## What this project is

iGame, the MUI front end for launching WHDLoad games, by George Sokianos
(walkero) and contributors. This repository, **WDrijver/iGame** (public,
a fork of `walkero-gr/iGame`), is where Apollo V4 work on it happens.
Upstream is the source of truth for iGame itself.

- Default branch of the fork: `develop`. Upstream's current branch is
  `master` (upstream `develop` stopped in January 2023).
- Add upstream as a remote: `git remote add upstream
  https://github.com/walkero-gr/iGame`.

## Rules

- **Upstream first.** A fix that is not Apollo-specific goes upstream as a
  pull request from a topic branch based on upstream `master`, without
  this project's CLAUDE.md, MEMORY.md and ROADMAP.md. Apollo-only work
  stays on this fork.
- **Target (exception, see ROADMAP):** upstream builds for 68000, 68030,
  68040, 68060, MorphOS and AmigaOS 4. Keep those builds working in
  anything meant for upstream; an Apollo build (68080) is an extra
  target, not a replacement.
- **Build** with ApolloCrossDev (`m68k-amigaos-gcc` from GCC-6.50-Dev on
  the PATH; `Makefile` builds every CPU variant). Upstream's build notes
  are on its wiki ("Compiling iGame").
- **Public repository:** no lab addresses, tokens or private tool names in
  any file here.
- **Licence:** GPL-3.0 (`COPYING`). Keep the credits; record changes in
  `CHANGELOG.md` the upstream way.
