# Suyu — Android arm64

The official libretro core for Android, unmodified, renamed from `suyu_libretro_android.so`.

- Upstream: https://github.com/suyu-emu/suyu-main
- Release: v0.1.4 (suyu v14.1.0), commit 96fdc5ff9eef5b72d7202c220a26241294b437cc
- Download: https://github.com/suyu-emu/suyu-main/releases/download/v0.1.4/suyu-libretro-android-arm64.zip
- Download SHA-256: 22e10216d64bb66a85529336592abd1d4139d5f775c140712527a0b5a18643d8
- Binary SHA-256: 1e77cdcce024d29641d67db01bcec26e9f89f92d7bb4ac711d1e026a01e3c05b
- Source code: `suyu-v14.1.0-source.tar.gz` and `suyu-v14.1.0-dependency-sources.tar`, in the same release
- License: GPL-3.0-or-later (`LICENSE.txt`, `THIRD-PARTY-NOTICES.txt`)
- Entry: `suyu_libretro.so` (ELF64, AArch64)

Keys and firmware are not included. It has no save states.

This release cannot be paused: the game goes on under the dock and in the background, so close it when you stop playing. The fix is in
the code of the project (commit 10c7b9210), but not in a release for Android yet.

Measured on a Poco X3 Pro (Snapdragon 860, 8 GB, Android 13): Super Mario 3D World + Bowser's Fury runs at 25 to 28 fps in its first menu and
takes 4.3 GB of memory.
