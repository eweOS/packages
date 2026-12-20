# Maintainer: Yukari Chiba <i@0x7f.cc>

pkgname=mpd
pkgver=0.24.20
pkgrel=2
pkgdesc="Flexible, powerful, server-side application for playing music"
arch=(x86_64 aarch64 riscv64 loongarch64)
url="https://www.musicpd.org/"
license=(
  BSD-2-Clause
  GPL-2.0-or-later
  ISC
  LGPL-2.1-only
)
depends=(
  hicolor-icon-theme
  pcre2
  zlib
  zziplib
)
makedepends=(
  alsa-lib
  boost
  bzip2
  curl
  dbus
  expat
  ffmpeg
  flac
  fluidsynth
  fmt
  git
  icu
  lame
  libmpdclient
  libogg
  libpulse
  libsamplerate
  libsndfile
  libvorbis
  linux-headers
  meson
  nlohmann-json
  openal
  pipewire
  sqlite
)
backup=(etc/$pkgname.conf)
source=(
  $pkgname::git+https://github.com/MusicPlayerDaemon/MPD.git#tag=v${pkgver}
  $pkgname.conf
  $pkgname.sysusers
  $pkgname.tmpfiles
  $pkgname.service
  back_inserter.patch
)
sha512sums=('b5882c18a3f4b24771a56ab107a986fe2b8548a8cf54d3b50c027c005ed13fbd4dd71686448843225b29899be1a116ef7151b58dac931de43da04cd87ff42be5'
            '00be5ce1b167492946e049c66de472a482ff1e1c8939f6029626ff842f6370f1b7a046958a8ae58d56eb9eb192a05448fcb2ec072fe8614a836ee9e9df4dd027'
            '88ba2b6624e7dddd13a51e6fb9c7a65226d0c5b0645183901d6434c23fa0aca605989be0c600f2197c99c1b4c64396477aa15ab3c427087e86bb652977428aae'
            'f0ea57836f575dec93b12afb6c730c706b8745d25811152960dcd1f079760c2adda0b8af8e16e8329cc073c3b4e00edbbeea959ec6e1f5003ea77b0b6478262a'
            '4aa30e7c38caeec231c0c811c4a11161656b2d5430158da0106e73dfb194339e1a40c0e265d332a3d17fdad15b013d071065619545aff03e5dede2baa66534e4'
            '8b2618202101fef6ba9d69ffe641a66d83f22a678ebd9d474327274fbb5ffdc21497fdf69504425943a66af55d5a77d736f62dcc55f50eca2c4aa99c8d3bd92b')

prepare() {
  _patch_ $pkgname
}

build() {
  local _disabled_comps=(
    adplug shine tremor io_uring chromaprint id3tag cdio_paranoia mms qobuz
    iso9660 ao jack shout audiofile faad gme mad mikmod modplug openmpt mpcdec
    mpg123 wavpack wildmidi sidplay twolame libmpdclient nfs
  )
  
  # NOTE: sndio conflicts with alsa
  # NOTE: nfs: field has incomplete type 'struct timeval'
  local _meson_options=(
    -D documentation=disabled
    -D sndio=disabled
    -D systemd=disabled
    -D b_ndebug=true
  )
  
  for _disabled_comp in "${_disabled_comps[@]}"; do
    _meson_options+=(-D ${_disabled_comp}=disabled)
  done

  ewe-meson "${_meson_options[@]}" build $pkgname
  ninja -C build
}

check() {
  ninja -C build test
}

package() {
  depends+=(
    alsa-lib libasound.so
    bzip2 libbz2.so
    curl libcurl.so
    dbus libdbus-1.so
    expat libexpat.so
    ffmpeg libav{codec,filter,format,util}.so
    flac libFLAC.so
    fluidsynth libfluidsynth.so
    fmt libfmt.so 
    icu libicui18n.so libicuuc.so
    lame libmp3lame.so
    libogg libogg.so
    pipewire
    libmpdclient libmpdclient.so
    libpulse libpulse.so
    libsamplerate libsamplerate.so
    libsndfile libsndfile.so
    libvorbis libvorbis{,enc}.so
    openal libopenal.so
    sqlite libsqlite3.so
  )

  DESTDIR="$pkgdir" ninja -C build install
  install -vDm 644 $pkgname/doc/${pkgname}conf.example -t "$pkgdir/usr/share/doc/$pkgname/"
  _install_license_ "$srcdir/$pkgname/LICENSES/BSD-2-Clause.txt" BSD-2-Clause.txt
  _install_license_ "$srcdir/$pkgname/LICENSES/GPL-2.0-or-later.txt" GPL-2.0-or-later.txt
  _install_license_ "$srcdir/$pkgname/LICENSES/ISC.txt" ISC.txt
  _install_license_ "$srcdir/$pkgname/LICENSES/LGPL-2.1-only.txt" LGPL-2.1-only.txt
  _dinit_install_services_ "$srcdir/$pkgname.service"
  install -vDm 644 $pkgname.conf -t "$pkgdir/etc/"
  install -vDm 644 $pkgname.sysusers "$pkgdir/usr/lib/sysusers.d/$pkgname.conf"
  install -vDm 644 $pkgname.tmpfiles "$pkgdir/usr/lib/tmpfiles.d/$pkgname.conf"
}
