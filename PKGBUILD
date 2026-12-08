# Maintainer: Yukari Chiba <i@0x7f.cc>

pkgname=pangomm-gtk3
_pkgname=pangomm
pkgver=2.46.5
pkgrel=1
pkgdesc="C++ bindings for Pango"
url="https://www.gtkmm.org/"
arch=(x86_64 aarch64 riscv64 loongarch64)
license=(LGPL)
depends=(pango glibmm-gtk3 cairomm-gtk3)
makedepends=(meson mm-common perl-xml-parser)
options=(!emptydirs)
source=("https://gitlab.gnome.org/GNOME/pangomm/-/archive/$pkgver/$_pkgname-$pkgver.tar.bz2")
sha256sums=('3f80901f7da33adeec3d198b9b1806d47faef4a7df240d56d86bdc436890395e')

build() {
  ewe-meson $_pkgname-$pkgver build \
    -D build-documentation=false \
    -D maintainer-mode=true
  meson compile -C build
}

package() {
  meson install -C build --destdir "$pkgdir"
}
