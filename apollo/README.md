# apollo/

Apollo V4 (ApolloOS R10) parts of this fork; this folder is on the fork's
`apollo` branch only and never goes upstream.

- `apollo.mk`: the defaults the GCC `Makefile` reads when it is there:
  `CPU=080`, `MUI_INC=apollo/include`, FlexCat from ApolloCrossDev.
  Build: put ApolloCrossDev's `GCC-6.50-Dev/bin` on the PATH and run `make`
  (gives `iGame.080`); `make CPU=000` etc. build the other 68k targets.
- `include/`: the NList, TextEditor and SDI headers the build needs (see
  `include/README.md` for origin, licences and the two Apollo changes).
- `dist/repos.prefs`: the ApolloOS R10 default repository list, `A-GAMES:`
  (R10 assigns it to `SYS:Personal/Games`); installed next to iGame.
