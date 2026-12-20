# Maintainer: Yukari Chiba <i@0x7f.cc>

pkgname=libuninameslist
pkgver=20261216
pkgrel=1
pkgdesc='Large, sparse array mapping each unicode code point to the annotation data for it'
url='https://github.com/fontforge/libuninameslist'
license=('BSD-3-Clause')
arch=('x86_64' 'aarch64' 'riscv64' 'loongarch64')
source=("https://github.com/fontforge/${pkgname}/releases/download/${pkgver}/${pkgname}-dist-${pkgver}.tar.gz")
sha256sums=('a6a4120c1884b87564aba99b5d4b34dceefd5f11a00738020b3bc917be34274a')

prepare() {
  cd ${pkgname}-${pkgver}
  autoreconf -fi
  automake --foreign -Wall
}

build() {
  cd ${pkgname}-${pkgver}
  ./configure --prefix=/usr
  make
}

package() {
  cd ${pkgname}-${pkgver}
  make DESTDIR="${pkgdir}" install
  _install_license_ LICENSE
}
