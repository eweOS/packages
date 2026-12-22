# Maintainer: Yukari Chiba <i@0x7f.cc>

pkgname=skalibs
pkgver=2.16.0.0
pkgrel=1
pkgdesc='A library suite supporting skarnet.org software.'
arch=(x86_64 aarch64 riscv64 loongarch64)
depends=(musl)
provides=(libskarnet.so)
url='http://skarnet.org/software/skalibs/'
license=(ISC)
source=("http://skarnet.org/software/skalibs/skalibs-${pkgver}.tar.gz")
sha256sums=('90a3deda94a40d7d6a4495fe6feaf91c0185e0428d59cbd150a1a468741269aa')

build()
{
  cd ${pkgname}-${pkgver}
  ./configure \
    --prefix=/usr \
    --enable-force-devr \
    --enable-tai-clock \
    --enable-pkgconfig
  make
}

package()
{
  cd ${pkgname}-${pkgver}
  make DESTDIR="${pkgdir}" PREFIX=/usr install
  _install_license_ COPYING
}
