# Maintainer: Yukari Chiba <i@0x7f.cc>

pkgname=svt-av1
pkgver=4.3.0
pkgrel=1
pkgdesc='Scalable Video Technology AV1 encoder and decoder'
arch=(x86_64 aarch64 riscv64 loongarch64)
url=https://gitlab.com/AOMediaCodec/SVT-AV1
license=(
  BSD-3-Clause-Clear
  LicenseRef-AOMPL-1.0
)
depends=(musl)
makedepends=(
  cmake
  git
  nasm
  ninja
)
provides=(libSvtAv1Enc.so)
source=("git+https://gitlab.com/AOMediaCodec/SVT-AV1.git#tag=v${pkgver}")
sha256sums=('b052e420812c68be010a361060b2e593e30e8191db89535eed0c913fabc75b39')

build() {
  cmake -S SVT-AV1 -B build -G Ninja \
    -DCMAKE_INSTALL_PREFIX=/usr \
    -DBUILD_SHARED_LIBS=ON \
    -DCMAKE_BUILD_TYPE=None \
    -DNATIVE=OFF
  ninja -C build
}

package() {
  DESTDIR="${pkgdir}" ninja -C build install
  install -Dm 644 SVT-AV1/{LICENSE,PATENTS}.md -t "${pkgdir}"/usr/share/licenses/svt-av1/
}
