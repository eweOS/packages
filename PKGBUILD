# Maintainer: Aleksana QwQ <me@aleksana.moe>
# Contributor: Felix Yan <felixonmars@archlinux.org>

pkgname=minisign
pkgver=2.0.0
pkgrel=1
pkgdesc="A dead simple tool to sign files and verify digital signatures."
arch=(x86_64 aarch64 riscv64 loongarch64)
url="https://github.com/jedisct1/minisign"
license=('custom:ISC')
depends=('libsodium')
makedepends=('cmake')
source=("$pkgname-$pkgver.tar.gz::https://github.com/jedisct1/minisign/archive/$pkgver.tar.gz")
sha512sums=('deea529ae9e64b0f9982ca14775773b010f05bcc359f3d42cbc0a94d8bec0b092e409ba58a6e45946643c4561954f5d142128f1d11d05245cc4656dbc77476d2')

prepare()
{
  mkdir -p build
}

build()
{
  cd build
  cmake ../minisign-$pkgver \
    -DCMAKE_INSTALL_PREFIX=/usr \
    -DCMAKE_BUILD_TYPE=Release
  make
}

package()
{
  make -C build DESTDIR="$pkgdir" install
  install -Dm644 minisign-$pkgver/LICENSE "$pkgdir"/usr/share/licenses/$pkgname/LICENSE
}
