# Maintainer: Aleksana QwQ <me@aleksana.moe>
# Contributor: Felix Yan <felixonmars@archlinux.org>

pkgname=minisign
pkgver=2.0.1
pkgrel=1
pkgdesc="A dead simple tool to sign files and verify digital signatures."
arch=(x86_64 aarch64 riscv64 loongarch64)
url="https://github.com/jedisct1/minisign"
license=('ISC')
depends=('libsodium')
makedepends=('cmake')
source=("$pkgname-$pkgver.tar.gz::https://github.com/jedisct1/minisign/archive/$pkgver.tar.gz")
sha512sums=('351d48fa35cf1c47ff570c2e0acebb8296ca566d5a367f1002f07d59d907264d3a8f14087b7ae143dc71a672d7dc53bcbbbf30e2a8a0b0fec557bd8bc2236a3a')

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
