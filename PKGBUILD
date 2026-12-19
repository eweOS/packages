# Maintainer: Yukari Chiba <i@0x7f.cc>

pkgname=cronie
pkgver=1.8.0
pkgrel=1
pkgdesc="Daemon that runs specified programs at scheduled times and related tools"
url="https://github.com/cronie-crond/cronie"
license=('GPL-2.0-or-later AND BSD-3-Clause AND BSD-2-Clause AND ISC AND LGPL-2.1-or-later')
arch=(x86_64 aarch64 riscv64 loongarch64)
depends=('bash')
makedepends=('autoconf')
source=(
  "$url/releases/download/${pkgname}-${pkgver}/${pkgname}-${pkgver}.tar.gz"
  cron.service
)
sha256sums=('5092c8604390df268965495198a809e7c76577156d747355cfe3ee2c6535d70b'
            '2573646115c9dc1cb2c22f9480f6f12d98ac611f6a5353a03cf0c6bf345fbe0b')

prepare()
{
  cd "${srcdir}/${pkgname}-${pkgver}"
  autoreconf -fiv
}

build()
{
  cd "${srcdir}/${pkgname}-${pkgver}"
  ./configure \
    --prefix=/usr \
    --sysconfdir=/etc \
    --localstatedir=/var \
    --sbindir=/usr/bin
  make
}

package()
{
  cd "${srcdir}/${pkgname}-${pkgver}"
  make DESTDIR="${pkgdir}" install

  install -d "$pkgdir/var/spool/cron"
  install -d "$pkgdir/etc/cron.d"
  install -d "$pkgdir/etc/dinit.d"
  echo "# Placeholder for deny files" > $pkgdir/etc/cron.deny
  _dinit_install_services_ $srcdir/cron.service
  _install_license_ COPYING COPYING
  _install_license_ COPYING.anacron COPYING.anacron
  _install_license_ COPYING.obstack COPYING.obstack
}
