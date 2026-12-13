# apollo/include

Headers the GCC build needs that ApolloCrossDev's m68k-amigaos-gcc does not
ship (`make` reads them through `apollo/apollo.mk`, `MUI_INC`). Copied
unchanged from ApolloOS R10 (WDrijver/ApolloOS-R10-Dev 1495749, which took
them from the AROS sources of these projects):

| File | Project | Licence |
|---|---|---|
| `mui/NList_mcc.h`, `mui/NListview_mcc.h` | NList classes (NList Open Source Team) | LGPL-2.1 (`COPYING.LGPL-2.1`) |
| `mui/TextEditor_mcc.h` | TextEditor.mcc (TextEditor.mcc Open Source Team) | LGPL-2.1 (`COPYING.LGPL-2.1`) |
| `SDI_compiler.h`, `SDI_hook.h`, `SDI_stdarg.h` | SDI headers (Dirk Stoecker, Jens Maus; adtools) | public domain |

Two changes for GCC with the NDK 3.2 headers (ApolloCrossDev), both
marked "Apollo:" in the file:

- `SDI_compiler.h`: `SAVEDS` is empty without `-fbaserel` (GCC 6.5 warns
  that `__saveds` needs it and ignores it).
- `SDI_hook.h`: `MakeHook`/`MakeStaticHook` cast to `h_Entry`'s type,
  `ULONG (*)()`, instead of `HOOKFUNC` (`unsigned long (*)()` in NDK 3.2,
  while `ULONG` is `unsigned int`), which gave a warning per hook.
