#!/bin/bash
# Downloads and builds the toolchains for tools/package.sh into one folder
# (default ../tools next to the repository):
#   - SDL 2.32.10: shared (native Linux build) and static (AppImage), with
#     the ALSA / PulseAudio / PipeWire sound backends (and X11 / Wayland
#     where the system has the headers)
#   - llvm-mingw and the SDL 2 mingw devel package (Windows)
#   - macOS 14.5 SDK and SDL2.framework (macOS Apple Silicon and Intel)
#   - rcodesign (ad-hoc signature of the macOS app)
#   - appimagetool and the type 2 runtime (AppImage)
# Used by the GitHub workflow (.github/workflows/build.yml); also works on a
# plain Ubuntu 24.04 with git, curl, cmake, clang, lld, gcc, python3-pil, zip.
set -e
REPO=$(cd "$(dirname "$0")/.." && pwd)
T=${1:-$(cd "$REPO/.." && pwd)/tools}
mkdir -p "$T"
T=$(cd "$T" && pwd)
cd "$T"
dl() { curl -fsSL --retry 3 -o "$2" "$1"; }
J=$(nproc)

if [ ! -f sdlstatic/lib/libSDL2.a ]; then
  [ -d SDL2src ] || { dl https://github.com/libsdl-org/SDL/releases/download/release-2.32.10/SDL2-2.32.10.tar.gz sdl.tgz; tar xzf sdl.tgz; mv SDL2-2.32.10 SDL2src; }
  # sound backends: the system headers, else headers made by sdlaudiodev.sh
  if ! pkg-config --exists alsa libpulse libpipewire-0.3; then
    bash "$REPO/tools/sdlaudiodev.sh" "$T/audiodev"
    export PKG_CONFIG_PATH=$T/audiodev/lib/pkgconfig
    PREFIX="-DCMAKE_PREFIX_PATH=$T/audiodev"
  fi
  rm -rf b1 b2
  mkdir -p b1 b2
  (cd b1 && cmake ../SDL2src -DCMAKE_BUILD_TYPE=Release -DSDL_SHARED=ON -DSDL_STATIC=OFF $PREFIX -DCMAKE_INSTALL_PREFIX=$T/sdlshared > ../sdl-shared.log && make -j$J > /dev/null && make install > /dev/null)
  (cd b2 && cmake ../SDL2src -DCMAKE_BUILD_TYPE=Release -DSDL_SHARED=OFF -DSDL_STATIC=ON -DSDL_STATIC_PIC=ON $PREFIX -DCMAKE_INSTALL_PREFIX=$T/sdlstatic > ../sdl-static.log && make -j$J > /dev/null && make install > /dev/null)
  grep -E "SDL_(ALSA|PULSEAUDIO|PIPEWIRE|X11|WAYLAND|OPENGL) " sdl-static.log || true
fi

if [ ! -d llvm-mingw-20261006-ucrt-ubuntu-22.04-x86_64 ]; then
  dl https://github.com/mstorsjo/llvm-mingw/releases/download/20261006/llvm-mingw-20261006-ucrt-ubuntu-22.04-x86_64.tar.xz mingw.txz
  tar xJf mingw.txz && rm mingw.txz
fi
if [ ! -d SDL2-2.32.10/x86_64-w64-mingw32 ]; then
  dl https://github.com/libsdl-org/SDL/releases/download/release-2.32.10/SDL2-devel-2.32.10-mingw.tar.gz sdlmingw.tgz
  tar xzf sdlmingw.tgz && rm sdlmingw.tgz
fi

if [ ! -d macsdk ]; then
  dl https://github.com/joseluisq/macosx-sdks/releases/download/14.5/MacOSX14.5.sdk.tar.xz macsdk.txz
  mkdir -p macsdk_x && tar xJf macsdk.txz -C macsdk_x && mv macsdk_x/MacOSX14.5.sdk macsdk && rm -rf macsdk_x macsdk.txz
fi
if [ ! -d sdlmac/SDL2/SDL2.framework ]; then
  dl https://github.com/libsdl-org/SDL/releases/download/release-2.32.10/SDL2-2.32.10.dmg sdl.dmg
  dl https://github.com/ip7z/7zip/releases/download/25.01/7z2501-linux-x64.tar.xz 7z.txz
  mkdir -p 7z && tar xJf 7z.txz -C 7z
  rm -rf sdlmac_x && mkdir -p sdlmac_x sdlmac/SDL2
  ./7z/7zz x -y -osdlmac_x sdl.dmg > /dev/null || true
  cp -a "$(find sdlmac_x -maxdepth 3 -name SDL2.framework -type d | head -1)" sdlmac/SDL2/
  rm -rf sdlmac_x sdl.dmg 7z.txz
fi

if [ ! -x rcodesign/apple-codesign-0.29.0-x86_64-unknown-linux-musl/rcodesign ]; then
  dl "https://github.com/indygreg/apple-platform-rs/releases/download/apple-codesign%2F0.29.0/apple-codesign-0.29.0-x86_64-unknown-linux-musl.tar.gz" rcs.tgz
  mkdir -p rcodesign && tar xzf rcs.tgz -C rcodesign && rm rcs.tgz
fi

if [ ! -x appimage/runtime-x86_64 ]; then
  mkdir -p appimage
  dl https://github.com/AppImage/appimagetool/releases/download/continuous/appimagetool-x86_64.AppImage appimage/appimagetool.AppImage
  dl https://github.com/AppImage/type2-runtime/releases/download/continuous/runtime-x86_64 appimage/runtime-x86_64
  chmod +x appimage/*
fi
echo "Toolchains ready in $T"
