#!/bin/bash
# Headers for the sound backends of SDL on Linux (ALSA, PulseAudio, PipeWire).
#
# SDL loads these libraries at run time (dlopen), but it only builds a
# backend when its headers are found at build time. Without them SDL is built
# with OSS, disk and dummy audio only, and on a normal Linux desktop the
# program finds no sound device. This script makes a small prefix with:
#   - alsa-lib, built from source (headers + libasound.so)
#   - PulseAudio and PipeWire headers, with stub libraries that only carry
#     the sonames (libpulse.so.0, libpipewire-0.3.so.0) and .pc files
# Use it before building SDL:
#   tools/sdlaudiodev.sh /path/to/prefix
#   PKG_CONFIG_PATH=/path/to/prefix/lib/pkgconfig cmake ... -DCMAKE_PREFIX_PATH=/path/to/prefix
set -e
P=${1:?usage: sdlaudiodev.sh PREFIX}
mkdir -p "$P"
P=$(cd "$P" && pwd)
SRC=$P/src
mkdir -p "$SRC"
cd "$SRC"
[ -d alsa-lib ] || git clone -q --depth 1 --branch v1.2.11 https://github.com/alsa-project/alsa-lib
[ -d pulseaudio ] || git clone -q --depth 1 --branch v16.1 https://github.com/pulseaudio/pulseaudio
[ -d pipewire ] || git clone -q --depth 1 --branch 1.0.5 https://github.com/PipeWire/pipewire

# ALSA: a real build of alsa-lib
(cd alsa-lib && autoreconf -fi > build.log 2>&1 &&
  ./configure --prefix="$P" --disable-python --disable-ucm --disable-topology --disable-old-symbols >> build.log 2>&1 &&
  make -j"$(nproc)" >> build.log 2>&1 && make install >> build.log 2>&1)

# PulseAudio and PipeWire: headers
mkdir -p "$P/include/pulse" "$P/include/pipewire-0.3/pipewire" "$P/include/spa-0.2" "$P/lib/pkgconfig"
cp pulseaudio/src/pulse/*.h "$P/include/pulse/"
sed -e 's/@PA_MAJOR@/16/g;s/@PA_MINOR@/1/g;s/@PA_API_VERSION@/12/;s/@PA_PROTOCOL_VERSION@/35/' \
  pulseaudio/src/pulse/version.h.in > "$P/include/pulse/version.h"
cp -r pipewire/src/pipewire/. "$P/include/pipewire-0.3/pipewire/"
find "$P/include/pipewire-0.3/pipewire" -type f ! -name '*.h' -delete
sed -e 's/@PIPEWIRE_VERSION_MAJOR@/1/g;s/@PIPEWIRE_VERSION_MINOR@/0/g;s/@PIPEWIRE_VERSION_MICRO@/5/g;s/@PIPEWIRE_API_VERSION@/"0.3"/' \
  pipewire/src/pipewire/version.h.in > "$P/include/pipewire-0.3/pipewire/version.h"
cp -r pipewire/spa/include/spa "$P/include/spa-0.2/"

# stub libraries: only their sonames end up in SDL (the real ones are loaded at run time)
cd "$P/lib"
echo "void gg_audio_stub(void) {}" > stub.c
gcc -shared -fPIC -o libpulse.so.0 -Wl,-soname,libpulse.so.0 stub.c && ln -sf libpulse.so.0 libpulse.so
gcc -shared -fPIC -o libpipewire-0.3.so.0 -Wl,-soname,libpipewire-0.3.so.0 stub.c && ln -sf libpipewire-0.3.so.0 libpipewire-0.3.so
rm stub.c
cat > pkgconfig/libpulse.pc <<EOF
prefix=$P
libdir=\${prefix}/lib
includedir=\${prefix}/include
Name: libpulse
Description: PulseAudio client interface (headers for dynamic loading)
Version: 16.1
Libs: -L\${libdir} -lpulse
Cflags: -I\${includedir} -D_REENTRANT
EOF
cat > pkgconfig/libpipewire-0.3.pc <<EOF
prefix=$P
libdir=\${prefix}/lib
includedir=\${prefix}/include
Name: libpipewire
Description: PipeWire interface (headers for dynamic loading)
Version: 1.0.5
Libs: -L\${libdir} -lpipewire-0.3
Cflags: -I\${includedir}/pipewire-0.3 -I\${includedir}/spa-0.2 -D_REENTRANT
EOF
echo "Sound backend headers in $P"
