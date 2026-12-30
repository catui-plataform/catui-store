# FFmpeg for Android arm64

Static GPL build of FFmpeg 9.1, with x264 and dav1d, for Android 9 and later. Built with [build.sh](build.sh) and the NDK r29.

| Source | SHA-256 |
|---|---|
| https://ffmpeg.org/releases/ffmpeg-9.1.tar.xz | `1a4d394ae63d190a526cd052eb4415c156b5c5e2df37efab41a7de0b8fde2433` |
| https://code.videolan.org/videolan/x264, commit `b35605ace3ddf7c1a5d67a2eb553f034aef41d55` | `cd71a7515b0e9a012e1ac9b1f8415bebcaf6fc97d4db32286642ac4c0fbe24f9` |
| https://downloads.videolan.org/pub/videolan/dav1d/1.6.0/dav1d-1.6.0.tar.xz | `bf6e056c1260cd0de03bacc41a49c738809750c7c3544ec2629070dc512562b7` |

The sources are not modified. The signature of the FFmpeg release was checked with its signing key (FCF986EA15E6E293A5644F10B4322F04D67658D8).

Store package SHA-256: `ac8e0f62add43157e25ff6732a8d5be36bf4010e39c2ea16de07cc5bfc5b7583`

Entry: `ffmpeg`, with the licenses of FFmpeg (GPL version 3) and dav1d. It has every decoder and demuxer of FFmpeg, and only the encoders and
muxers CATui uses. There is no network, ffprobe nor ffplay.

CATui runs it as a separate program (never linked) to turn the player's GIFs and videos into the frames of a tile of media, and a wallpaper into a
small video for the other devices of the player.
