# Maintainer: Yukari Chiba <i@0x7f.cc>
# Contributor: Aleksana QwQ <me@aleksana.moe>

pkgname=libgpg-error
pkgver=1.62
pkgrel=1
pkgdesc="Support library for libgcrypt"
arch=(x86_64 aarch64 riscv64 loongarch64)
url="https://www.gnupg.org"
license=('LGPL-2.1-or-later' 'BSD-3-Clause OR LGPL-2.1-or-later' 'FSFULLR' 'GPL-2.0-or-later')
depends=('musl' 'sh')
source=(https://www.gnupg.org/ftp/gcrypt/libgpg-error/${pkgname}-${pkgver}.tar.bz2)
sha1sums=('fde1b3ac3dbbca3971069528d22e3627d67615c5')

prepare()
{
  cd ${pkgname}-${pkgver}
  autoreconf -vfi
}

build()
{
  cd ${pkgname}-${pkgver}
  ./configure --prefix=/usr
  make
}

check()
{
  cd ${pkgname}-${pkgver}
  make check
}

package()
{
  cd ${pkgname}-${pkgver}
  make DESTDIR="${pkgdir}/" install
  _install_license_ "$srcdir/${pkgname}-${pkgver}/COPYING" COPYING
  _install_license_ "$srcdir/${pkgname}-${pkgver}/COPYING.LIB" COPYING.LIB
}
