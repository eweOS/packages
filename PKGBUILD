# Maintainer: Yukari Chiba <i@0x7f.cc>

_pkgname=fcgi2
pkgname=fcgi
pkgver=2.4.11
pkgrel=1
pkgdesc="A language independent, high performant extension to CGI"
arch=(x86_64 aarch64 riscv64 loongarch64)
license=('LicenseRef-OML')
url='https://fastcgi-archives.github.io/'
source=("$pkgname-$pkgver.tar.gz::https://github.com/FastCGI-Archives/$_pkgname/archive/refs/tags/$pkgver.tar.gz")
sha256sums=('2dadc907f5e47ee250d4c62900bd2c42a1e568a99b6afaa7f8a971cd17480a25')

prepare()
{
  cd "$_pkgname-$pkgver"
  ./autogen.sh
}

build()
{
  cd "$_pkgname-$pkgver"
  ./configure --prefix=/usr
  make
}

check()
{
  cd "$_pkgname-$pkgver"
  make check
}

package()
{
  cd "$_pkgname-$pkgver"
  make DESTDIR="$pkgdir" install
  _install_license_ LICENSE.md
}
