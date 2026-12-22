# Maintainer: Yukari Chiba <i@0x7f.cc>

pkgname=nvtop
pkgver=4.0.0
pkgrel=1
pkgdesc="Interactive GPU and accelerator process monitor"
arch=(x86_64 aarch64 riscv64 loongarch64)
url="https://github.com/Syllo/nvtop"
license=('GPL-3.0-or-later')
depends=('ncurses' 'libudev' 'hicolor-icon-theme')
makedepends=('cmake' 'libdrm' 'linux-headers')
source=("https://github.com/Syllo/nvtop/archive/$pkgver/$pkgname-$pkgver.tar.gz")
sha512sums=('94982a4926626385ec1e6d5fbf3841452b351aab834d360de8b6224d8350da20657f857b2c21997de7c2dac7e049068eb50192d760dbbada7cff494682f7b0ce')

build() {
  local cmake_options=(
    -S "$pkgname-$pkgver"
    -B build
    -DCMAKE_BUILD_TYPE=RelWithDebInfo
    -DCMAKE_INSTALL_PREFIX=/usr
    -DNVIDIA_SUPPORT=ON
    -DAMDGPU_SUPPORT=ON
  )

  cmake "${cmake_options[@]}"
  cmake --build build
}

package() {
  DESTDIR="$pkgdir" cmake --install build
  _install_license_ "$srcdir/$pkgname-$pkgver/COPYING"
}
