# Snes9x — Android arm64

Built by the release workflow of CATui. The commit is the one of the arm32 core, because everyone in a party needs the same code.

- Upstream: https://github.com/libretro/snes9x
- Commit: fae2fea08f74180759ef540ee94259213f503480
- Flags: `-O3`, ndk-build with the `Android.mk` of `libretro/jni`, NDK 29.0.14206865, Android 9 (API 28)
- Binary SHA-256: 75665259fb5e8de7e494ef5baee98ea64907a39f3d78e51ababfa5696acc297f
- Entry: `snes9x_libretro.so` (ELF64, AArch64)
- License: `LICENSE.txt`, non-commercial use only
