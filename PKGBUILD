# Maintainer: Yukari Chiba <i@0x7f.cc>

pkgname=librevenge
pkgver=0.0.7
pkgrel=1
pkgdesc="library for REVerses ENGineered formats filters"
arch=('x86_64' 'aarch64' 'riscv64' 'loongarch64')
url="https://sf.net/p/libwpd/librevenge/"
# src/lib/RVNGOLEStream.{h,cpp} are BSD
license=('LGPL-2.1-or-later OR MPL-2.0' 'BSD-3-Clause')
depends=('zlib')
makedepends=('boost' 'cppunit' 'autoconf')
source=(https://sourceforge.net/projects/libwpd/files/librevenge/$pkgname-$pkgver/$pkgname-$pkgver.tar.xz)
sha256sums=('8ffaf60e29ba53a2becb662502987044d718cd5a79ee0dee173a8839b0f31360')

prepare() {
  cd $pkgname-$pkgver
  autoreconf -fiv
}

build() {
  cd $pkgname-$pkgver
  ./configure --prefix=/usr --disable-werror
  sed -i -e 's/ -shared / -Wl,-O1,--as-needed\0/g' libtool
  make
}

check() {
  cd $pkgname-$pkgver
  make check
}

package() {
  cd $pkgname-$pkgver
  make DESTDIR="$pkgdir/" install
  install -D -m644 COPYING.{LGPL,MPL} -t "${pkgdir}/usr/share/licenses/${pkgname}/"
}
