# Maintainer: Yukari Chiba <i@0x7f.cc>

pkgname=libmpdclient
pkgver=2.28
pkgrel=1
pkgdesc="C library to implement a MPD client"
arch=(x86_64 aarch64 riscv64 loongarch64)
url="https://www.musicpd.org/libs/libmpdclient/"
license=(BSD-2-Clause BSD-3-Clause)
makedepends=(meson)
provides=(libmpdclient.so)
source=("https://www.musicpd.org/download/$pkgname/${pkgver%.*}/$pkgname-$pkgver.tar.xz")
sha512sums=('cacbcfbf35e34b610321e74db9df46c0a20cfcce37af36dcb0d5aec1fe4c4bc612614646806d1518c98b29d4696c429c3c8d81e158fbec99a334070df3a5f09b')

build() {
  ewe-meson build "$pkgname-$pkgver"
  meson compile -C build
}

package() {
  meson install -C build --destdir "$pkgdir"
  install -vdm 755 "$pkgdir/usr/share/licenses/$pkgname"
  ln -sv "/usr/share/doc/$pkgname/BSD-2-Clause.txt" "$pkgdir/usr/share/licenses/$pkgname/"
  ln -sv "/usr/share/doc/$pkgname/BSD-3-Clause.txt" "$pkgdir/usr/share/licenses/$pkgname/"
}

