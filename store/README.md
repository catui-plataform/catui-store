# Store

CATui packages are organized as `<platform>/<architecture>/<category>/<emulator>/`.
Current targets: `windows/x86_64`, `linux/x86_64`, `android/arm32` and `android/arm64`. Categories are `cores` (Libretro), `seamless`
(complete native emulator distributions) and `tools` (programs CATui itself runs, `runtime: "tool"`: FFmpeg, which
the native CATui uses for the GIFs and videos of the media of the home; the Godot CATui ignores this category). Future targets can use
`macos`, and architectures `x86_64`, `x86_32`, `arm64`, `arm32`.

The catalog is written twice, with the same packages: `catalog.json` at the root, read by CATui from 1.0.0 on, and `store/catalog.json`,
read by the build-zero releases, which only accept addresses with the old name of this repository (`CATui`).

`catalog.json` schema 2 declares each package's target, runtime, version, SHA-256,
exact entry point, icon, extensions, upstream repository and RetroAchievements capability.
CATui filters targets before showing or installing a package. Seamless also requires
the optional `catui-seamless` addon and a compatible native extension.

To update a package:

1. Replace its binary/archive and update `<platform>/<architecture>/<category>/<id>/manifest.json`.
2. Run `node store/build-catalog.mjs`.
3. Run `node store/build-catalog.mjs --check`.
4. Publish all changed files and both generated catalogs together.

The initial Linux x86_64 test batch contains Citra, mGBA, Snes9x, Mesen and
Genesis Plus GX, matching their Windows package IDs and metadata. Linux cores
use unmodified `.so` binaries from the Libretro buildbot and `packageType: "so"`.
Each `SOURCE.md` records the download URL and archive/binary checksums. The
catalog builder validates ELF format, shared library type and CPU architecture.
Publishing is for manual CATui testing and does not establish game compatibility.

Linux x86_64 Seamless packages now include Eden 0.2.1, shadPS4 0.21.0, Cemu 2.6,
RPCS3 0.0.43-20371 and PCSX2 2.8.2. Each package contains its official Linux
AppImage inside a ZIP, with the exact entry declared in the manifest. The
shadPS4 ZIP is retained byte for byte; the other official AppImages are wrapped
without altering their contents. These require the Linux Seamless backend,
the updated Linux-aware CATui Store installer, and working AppImage/FUSE support.
The installer restores execute permissions after extraction. The generator
checks the ZIP entry's ELF format and CPU architecture before publishing.
Upstream downloads and checksums are recorded in each `SOURCE.md`.

Android arm32 packages are Libretro cores for projectors, TV boxes and other 32-bit devices, run by CATui for Android.
All were measured on a 1.3 GHz Cortex-A53, see each `SOURCE.md`. Mesen is not offered because it only reaches 34 fps
there, so FCEUmm is the NES core. Snes9x is the same binary CATui includes. There is no Citra, which is only built for arm64.

Android arm64 has Suyu, the Nintendo Switch core, as released by its project. It needs the keys of the player's console and a CATui newer than 1.1.0:
older versions list it, but don't use it.

Eden (Nintendo Switch) and ARMSX2 (PlayStation 2) for Android arm64 are modified builds made for CATui, with their code in `source.tar.gz`.
They need a CATui newer than 1.1.0 too.
mGBA (Game Boy Advance, Game Boy) for Android arm64 is the Libretro buildbot binary, like the arm32 one.

Core source archives and integration patches remain alongside their existing packages
in `windows/x86_64/cores/<id>/source/`. Native distributions retain their complete
runtime files in ZIP format; `entryFilename` is relative to the ZIP root and is never
inferred from the first EXE. RPCS3's official 7z is repacked as ZIP without modifying
its files; `SOURCE.md` records upstream release and checksums. No ROMs, firmware,
BIOS or encryption keys are redistributed. Those remain the user's responsibility.

RetroAchievements availability describes CATui's memory-backed frontend integration,
not emulator certification. PS3, PS4, Wii U and Switch packages are currently marked
unavailable. Reference: https://docs.retroachievements.org/general/emulator-support-and-issues.html

CATui always reads the published catalog and downloads packages from this repository.
It does not ship a fallback package inventory. If the catalog has no matching target,
the corresponding Store category is empty. Installed runtimes remain on the user's machine.

Switch 2 packages include Lichii `build-715` (2026.12.1) and Eglantine `v1.0.1`, each with
its own package ID and settings. Both declare `.nup` and loose ExeFS (`folder`)
content. Linux packages contain the upstream SDL executable and its bundled
shared-library dependencies; Windows entry points remain `eden-cli.exe`.
Lichii's Windows package excludes the Qt GUI and its updater executables to stay below GitHub's file limit; the supplied DLL/plugin runtime is retained. See each package's
`SOURCE.md` for the exact source revision, release and hashes. NUP discovery
and Lichii launch require an updated CATui application.
