# Maintainer: Yukari Chiba <i@0x7f.cc>

pkgname=libpciaccess
pkgver=0.19.1
pkgrel=1
pkgdesc="X11 PCI access library"
arch=(x86_64 aarch64 riscv64 loongarch64)
license=('custom')
makedepends=('meson')
url="https://xorg.freedesktop.org/"
source=(${url}/releases/individual/lib/${pkgname}-${pkgver}.tar.xz)
sha512sums=('24d86b191327a2d4c6dd3b7eceb80e5bbc92da0eaa269285089049c15d6ca7039308303f2a0f8e64262ad6c3950dc147cf887f9f29584c8625997369b225c8e8')

build()
{
  CFLAGS="$CFLAGS -D_LARGEFILE64_SOURCE" ewe-meson ${pkgname}-${pkgver} build
  ninja -C build
}

package()
{
  DESTDIR="${pkgdir}" ninja -C build install
  install -Dm644 $pkgname-$pkgver/COPYING -t "${pkgdir}/usr/share/licenses/${pkgname}/"
}
