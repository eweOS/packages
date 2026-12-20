# Maintainer: Yukari Chiba <i@0x7f.cc>

pkgname=vnstat
pkgver=2.14
pkgrel=2
pkgdesc="A console-based network traffic monitor"
arch=(x86_64 aarch64 riscv64 loongarch64)
url="https://humdi.net/vnstat/"
license=('GPL-2.0-only')
depends=('bash' 'sqlite')
makedepends=('gd' 'autoconf')
optdepends=('gd: image output' 'perl: for vnstat.cgi')
backup=(etc/vnstat.conf)
source=(https://humdi.net/vnstat/$pkgname-$pkgver.tar.gz vnstat.service)
sha256sums=('8ba2119b3c6f780775135f9c9fa7236867da67e2f93649f1313319b9cf48f87c'
            'd71419b15b9e744afb13fe618c3239fd0ae4d755491458ae31a1425fa91331fb')

prepare() {
  cd $pkgname-$pkgver
  autoreconf -fiv
}

build() {
  cd $pkgname-$pkgver
  ./configure --prefix=/usr --sbindir=/usr/bin --sysconfdir=/etc
  make
}

package() {
  cd $pkgname-$pkgver
  make DESTDIR="$pkgdir" install
  install -Dm0755 examples/vnstat.cgi -t "$pkgdir"/usr/share/doc/vnstat/examples
  _dinit_install_services_ $srcdir/vnstat.service
}
