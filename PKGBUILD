# Maintainer: Yukari Chiba <i@0x7f.cc>

pkgname=libstatgrab
pkgver=0.92.2
pkgrel=1
pkgdesc="A library that provides cross platform access to statistics about the system on which it's run"
arch=('x86_64' 'aarch64' 'riscv64' 'loongarch64')
url="https://www.i-scream.org/libstatgrab"
license=('LGPL-2.1-or-later' 'GPL-2.0-or-later')
depends=('ncurses' 'perl')
makedepends=('linux-headers' 'autoconf')
options=('!makeflags')
source=(https://www.mirrorservice.org/sites/ftp.i-scream.org/pub/i-scream/$pkgname/$pkgname-$pkgver.tar.gz)
sha256sums=('ff559fcd4da75a4023af986c02c52ad51d4b68ae83fc0c8c461026126a8ebefa')

prepare() {
  cd "${srcdir}/$pkgname-$pkgver"
  autoreconf -fiv
}

build() {
  cd "${srcdir}"/$pkgname-$pkgver

  ./configure --prefix=/usr
  make
}

package() {
  cd "${srcdir}"/$pkgname-$pkgver

  make DESTDIR="${pkgdir}" install
}
