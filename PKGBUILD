# Maintainer: Yukari Chiba <i@0x7f.cc>

pkgname=woff2
pkgver=1.0.3
pkgrel=1
pkgdesc="Web Open Font Format 2 reference implementation"
url="https://github.com/google/woff2"
arch=(x86_64 aarch64 riscv64 loongarch64)
license=(MIT)
depends=(brotli)
makedepends=(git cmake ninja)
provides=(libwoff2{common,dec,enc}.so)
source=("git+$url#tag=v$pkgver")
sha512sums=('c726dac876309d1211ae3fa11bac03be01e340440d50b6fac25c18246a54a42a8158420c2a58776db0136a7f98c734baf6778eb4325aec2cf0bef724dc25bd0b')

prepare() {
  cd woff2

  # Install binaries
  sed -i 's/NOT BUILD_SHARED_LIBS/TRUE/' CMakeLists.txt
}

build() {
  cmake -S woff2 -B build -G Ninja \
    -DCMAKE_INSTALL_PREFIX=/usr \
    -DCMAKE_INSTALL_LIBDIR=/usr/lib \
    -DCMAKE_BUILD_TYPE=None \
    -DCMAKE_POLICY_VERSION_MINIMUM=3.5
  cmake --build build
}

package() {
  DESTDIR="$pkgdir" cmake --install build
  install -Dt "$pkgdir/usr/share/licenses/$pkgname" -m644 woff2/LICENSE
}
