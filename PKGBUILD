# Maintainer: Yukari Chiba <i@0x7f.cc>
# Contributor: Aleksana QwQ <me@aleksana.moe>

pkgname=cmocka
epoch=2
pkgver=2.0.4
pkgrel=1
pkgdesc='Elegant unit testing framework for C with support for mock objects'
url='https://cmocka.org/'
arch=(x86_64 aarch64 riscv64 loongarch64)
license=('Apache-2.0')
depends=('musl')
makedepends=('cmake' 'git')
source=(https://cmocka.org/files/2.0/cmocka-${pkgver}.tar.xz)
sha512sums=('41aa9be402886145488c0dcb5465d3c0210c60a231a63bd8123e67c0aea5cb8a1a55e0fcb54f6337e6ca588b694387cd0e76996d6d9d559294b380494c7188da')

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
