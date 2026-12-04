# Maintainer: Yukari Chiba <i@0x7f.cc>

pkgname=fcgiwrap
pkgver=1.1.1
pkgrel=1
pkgdesc='A simple server for running CGI applications over FastCGI.'
arch=(x86_64 aarch64 riscv64 loongarch64)
license=('MIT')
url='https://www.nginx.com/resources/wiki/start/topics/examples/fcgiwrap/'
depends=('fcgi')
source=(
  "https://github.com/gnosek/${pkgname}/archive/refs/tags/${pkgver}.tar.gz"
  fcgiwrap.service
  fcgiwrap.tmpfiles
)
sha256sums=('b71f0dff6513f60ffaa8dd17f0f4f09beb815861df0a724eb03faf339c6bb387'
            '39df5838744316df0d6b233fce04dc5757f4b9e8319942ea12249bfbb4be38cf'
            'e28e199514eaa7d7c649fc8be0ecef8d56e66f2d317a14d1713dfd3805c984e2')

prepare()
{
  cd ${pkgbase}-${pkgver}
  autoreconf -i
}

build()
{
  cd ${pkgbase}-${pkgver}
  ./configure --prefix=/usr --mandir=/share/man --sbindir=/bin
  make
}

package()
{
  cd ${pkgbase}-${pkgver}
  make DESTDIR="${pkgdir}" install
  _dinit_install_services_ $srcdir/fcgiwrap.service
  _install_tmpfiles_ $srcdir/fcgiwrap.tmpfiles
}
