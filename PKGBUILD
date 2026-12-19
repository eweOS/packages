# Maintainer: Yukari Chiba <i@0x7f.cc>

pkgname=libspiro
pkgver=20261208
pkgrel=1
pkgdesc='Library that simplifies the drawing of beautiful curves'
arch=(x86_64 aarch64 riscv64 loongarch64)
url='https://github.com/fontforge/libspiro'
license=(GPL-3.0-or-later)
makedepends=(git)
source=("git+https://github.com/fontforge/libspiro.git#tag=$pkgver")
sha256sums=('9ff7c6ecb893e90b68f27a619ad096a46a494c1b7b83a97a8de6512ccee1cb3c')

prepare() {
  cd $pkgname
  autoreconf -fi
}

build() {
  cd $pkgname
  ./configure \
    --prefix=/usr \
    --sysconfdir=/etc \
    --localstatedir=/var
  make
}

check() {
  cd $pkgname
  make check
}

package() {
  cd $pkgname
  make DESTDIR="$pkgdir" install
}
