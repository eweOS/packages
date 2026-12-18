# Maintainer: Yukari Chiba <i@0x7f.cc>

pkgname=ncmpc
pkgver=0.56
pkgrel=1
pkgdesc="Fully featured MPD client which runs in a terminal"
arch=(x86_64 aarch64 riscv64 loongarch64)
url=https://www.musicpd.org/clients/ncmpc/
license=(GPL-2.0-or-later)
depends=(
  pcre2
)
makedepends=(
  boost
  fmt
  libmpdclient
  meson
  ncurses
)
optdepends=(
  'python: for lyrics scripts'
  'python-beautifulsoup4: for lyrics scripts'
  'python-requests: for lyrics scripts'
)
source=("https://www.musicpd.org/download/$pkgname/${pkgver%%.*}/$pkgname-$pkgver.tar.xz")
sha512sums=('3b72f74b20568641abd4918376e952ab2cd9ea138d958157fc487393a49306c0ba5d9beff21421ce4fdf6bf176a4cdaf1acc0c98ab02c503fce81f04c8b704f2')

build() {
  # musl does not provide the C23 c8rtomb/mbrtoc8 functions required by the
  # charset feature; avahi is not packaged in eweOS, so disable Zeroconf.
  ewe-meson -D lyrics_screen=true -D lirc=disabled -D chat_screen=true \
    -D documentation=disabled -D charset=disabled -D zeroconf=disabled \
    build "$pkgname-$pkgver"
  meson compile -C build
}

check() {
  meson test -C build --print-errorlogs
}

package() {
  depends+=(
    fmt libfmt.so
    libmpdclient libmpdclient.so
    ncurses libncursesw.so
  )

  meson install -C build --destdir "$pkgdir"
}
