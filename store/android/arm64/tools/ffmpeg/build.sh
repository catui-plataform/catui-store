#!/usr/bin/env bash
# Builds the FFmpeg of the CATui store for Android, static, with x264 and dav1d.
#   ANDROID_NDK=<ndk r29> build.sh <arm64 | arm32> <folder to work in>        needs meson, ninja and make
# Output: <folder>/<arch>/ffmpeg-android-<arch>.zip
set -euo pipefail
arch="$1" work="$(mkdir -p "$2" && cd "$2" && pwd)" jobs="${JOBS:-4}"
FFMPEG=9.1 FFMPEG_SHA256=1a4d394ae63d190a526cd052eb4415c156b5c5e2df37efab41a7de0b8fde2433
X264=b35605ace3ddf7c1a5d67a2eb553f034aef41d55 X264_SHA256=cd71a7515b0e9a012e1ac9b1f8415bebcaf6fc97d4db32286642ac4c0fbe24f9
DAV1D=1.6.0 DAV1D_SHA256=bf6e056c1260cd0de03bacc41a49c738809750c7c3544ec2629070dc512562b7
case "$arch" in
    arm64) triple=aarch64-linux-android cpu=aarch64 host=aarch64-linux flags="" ;;
    arm32) triple=armv7a-linux-androideabi cpu=arm host=arm-linux flags="-march=armv7-a -mfpu=neon -mfloat-abi=softfp" ;;
    *) echo "arm64 or arm32" >&2; exit 1 ;;
esac
bin="$ANDROID_NDK/toolchains/llvm/prebuilt/linux-x86_64/bin" cc="$ANDROID_NDK/toolchains/llvm/prebuilt/linux-x86_64/bin/${triple}28-clang"
out="$work/$arch" && mkdir -p "$out" "$work/got"

bring() {  # url sha256 folder
    local file="$work/got/$3.tar"
    [ -f "$file" ] || curl -fsSL -o "$file" "$1"
    echo "$2  $file" | sha256sum -c --quiet
    rm -rf "${out:?}/$3" && mkdir "$out/$3" && tar -xf "$file" -C "$out/$3" --strip-components=1
}
bring "https://ffmpeg.org/releases/ffmpeg-$FFMPEG.tar.xz" "$FFMPEG_SHA256" ffmpeg
bring "https://code.videolan.org/videolan/x264/-/archive/$X264/x264-$X264.tar.gz" "$X264_SHA256" x264
bring "https://downloads.videolan.org/pub/videolan/dav1d/$DAV1D/dav1d-$DAV1D.tar.xz" "$DAV1D_SHA256" dav1d

deps="$out/deps"
cd "$out/x264"
CC="$cc" AR="$bin/llvm-ar" RANLIB="$bin/llvm-ranlib" STRIP="$bin/llvm-strip" STRINGS="$bin/llvm-strings" ./configure --prefix="$deps" --host="$host" --cross-prefix="$bin/llvm-" \
    --enable-static --enable-pic --disable-cli --disable-opencl --bit-depth=8 --extra-cflags="$flags" --extra-asflags="$flags"
make -j"$jobs" install

cat >"$out/cross.txt" <<EOF
[binaries]
c = '$cc'
ar = '$bin/llvm-ar'
strip = '$bin/llvm-strip'
[built-in options]
c_args = [$(printf "'%s'," $flags | sed "s/'',//;s/,$//")]
[host_machine]
system = 'android'
cpu_family = '$cpu'
cpu = '$cpu'
endian = 'little'
EOF
meson setup "$out/dav1d/made" "$out/dav1d" --cross-file "$out/cross.txt" --prefix "$deps" --libdir lib --buildtype release --default-library static -Denable_tools=false -Denable_tests=false
ninja -C "$out/dav1d/made" -j "$jobs" install

cd "$out/ffmpeg"
PKG_CONFIG_LIBDIR="$deps/lib/pkgconfig" ./configure --prefix="$out/made" --target-os=android --arch="$cpu" --enable-cross-compile --cc="$cc" --ar="$bin/llvm-ar" --ranlib="$bin/llvm-ranlib" --nm="$bin/llvm-nm" --strip="$bin/llvm-strip" \
    --pkg-config=pkg-config --pkg-config-flags=--static --extra-cflags="$flags -I$deps/include" --extra-ldflags="-static -L$deps/lib" --enable-neon --enable-gpl --enable-version3 --enable-static --disable-shared --enable-pic \
    --disable-autodetect --enable-zlib --enable-libx264 --enable-libdav1d --disable-doc --disable-debug --disable-ffprobe --disable-ffplay --disable-network --disable-avdevice --disable-vulkan \
    --disable-encoders --enable-encoder=pam,png,mjpeg,rawvideo,libx264 --disable-muxers --enable-muxer=image2,image2pipe,mp4,mov,rawvideo,null
make -j"$jobs" ffmpeg
"$bin/llvm-strip" ffmpeg
rm -rf "$out/package" && mkdir "$out/package" && cp ffmpeg "$out/package/" && cp COPYING.GPLv3 "$out/package/LICENSE.txt"
cp "$out/dav1d/COPYING" "$out/package/LICENSE-dav1d.txt"
# fixed dates, so the same build gives the same file
python3 - "$out/package" "$out/ffmpeg-android-$arch.zip" <<'EOF'
import os, sys, zipfile
folder, to = sys.argv[1:]
with zipfile.ZipFile(to, "w", zipfile.ZIP_DEFLATED, compresslevel=9) as z:
    for name in sorted(os.listdir(folder)):
        info = zipfile.ZipInfo(name, (2026, 1, 1, 0, 0, 0))
        info.compress_type, info.external_attr = zipfile.ZIP_DEFLATED, (0o755 if name == "ffmpeg" else 0o644) << 16
        z.writestr(info, open(os.path.join(folder, name), "rb").read())
EOF
sha256sum "$out/ffmpeg-android-$arch.zip"
