# Maintainer: Yukari Chiba <i@0x7f.cc>
# Contributor: Aleksana QwQ <me@aleksana.moe>

pkgname=cmocka
epoch=2
pkgver=2.0.5
pkgrel=1
pkgdesc='Elegant unit testing framework for C with support for mock objects'
url='https://cmocka.org/'
arch=(x86_64 aarch64 riscv64 loongarch64)
license=('Apache-2.0')
depends=('musl')
makedepends=('cmake' 'git')
source=(https://cmocka.org/files/2.0/cmocka-${pkgver}.tar.xz)
sha512sums=('adb383eabd89e360c9c7d1521921483312da38ccdbd10a3492ceaa11f38bfb369811a34bc29705e237af4ce0ef0b67bc6f08fb015eb1fe0ae56ad14f33358eae')

prepare()
{
  cd $pkgname-$pkgver
  mkdir build
}

build()
{
  cd $pkgname-$pkgver/build
  # no examples: failed with lto: https://gitlab.com/cmocka/cmocka/-/issues/14
  cmake .. \
    -DCMAKE_INSTALL_PREFIX=/usr \
    -DCMAKE_INSTALL_LIBDIR=lib \
    -DCMAKE_BUILD_TYPE=Release \
    -DUNIT_TESTING=ON \
    -DWITH_EXAMPLES=OFF
  make
}

check()
{
  cd $pkgname-$pkgver/build
  make test
}

package()
{
  cd $pkgname-$pkgver/build
  make install DESTDIR="$pkgdir"
}
