# Snes9x — Android arm32

Built for CATui. The commit is the one of the arm64 core, because everyone in a party needs the same code.

- Upstream: https://github.com/libretro/snes9x
- Commit: fae2fea08f74180759ef540ee94259213f503480
- Flags: `-O3 -marm -mcpu=cortex-a7 -mfpu=neon-vfpv4`, ndk-build, Android 9 (API 28)
- Binary SHA-256: 77333437ecf6071bbe3f193873c4d53393805006802fc6bed2ca12de0a89423e
- Entry: `snes9x_libretro.so` (ELF32, ARM)
- License: `LICENSE.txt`, non-commercial use only

Measured on a projector with a Cortex-A53 at 1.3 GHz (Android 11), over the first 40 seconds of each game without a window:
Super Metroid 92 fps, Kirby Super Star 59 fps.
