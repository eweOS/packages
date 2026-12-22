# Maintainer: Yao Zi <me@ziyao.cc>

pkgname=lame
pkgver=4.1
pkgrel=1
pkgdesc='a high quality MP3 encoder licensed under the LGPL.'
url='https://lame.sourceforge.io/'
arch=(x86_64 aarch64 riscv64 loongarch64)
license=(LGPL-2.0-or-later)
depends=(musl mpg123)
makedepends=(autoconf)
source=("https://sourceforge.net/projects/lame/files/lame/$pkgver/lame-$pkgver.tar.gz")
provides=('libmp3lame.so')
sha256sums=('9e429838b6f7d222c1c8b13aba22adf51a3dbb5e85ef835a1a9dc3d17967bb11')

prepare() {
  cd lame-$pkgver
  autoreconf -fiv
}

build () {
  cd lame-$pkgver
  ./configure --prefix=/usr --enable-mp3rtp --enable-shared
  make
}

check() {
  cd lame-$pkgver
  make test
}

package() {
  cd lame-$pkgver
  make install DESTDIR="$pkgdir"
}
