# Maintainer: Yukari Chiba <i@0x7f.cc>

pkgname=foot
pkgdesc='A fast, lightweight and minimalistic Wayland terminal emulator'
pkgver=1.29.0
pkgrel=1
url="https://codeberg.org/dnkl/$pkgname"
arch=(x86_64 aarch64 riscv64 loongarch64)
license=(MIT)
makedepends=(
  meson
  ninja
  python
  tllist
  scdoc
  wayland-protocols
  git
  linux-headers
)
depends=(
  fontconfig
  fcft
  hicolor-icon-theme
  libxkbcommon
  ncurses
  pixman
  libutf8proc
  wayland
)
source=("$pkgname-$pkgver.tar.gz::$url/archive/$pkgver.tar.gz")
sha256sums=('52020beae63a66e747d8712e07d5dbf36c2133b04b7153dc53e1366f085a4e38')

build() {
  ewe-meson $pkgname build \
    --buildtype=release \
    -D terminfo=disabled
  meson compile -C build
}

check() {
  meson test -C build
}

package() {
  meson install -C build --destdir "$pkgdir"
  _install_license_ "$srcdir/foot/LICENSE"
}
