# Maintainer: Yukari Chiba <i@0x7f.cc>

pkgname=cmake
pkgver=4.5.2
_major_minor=${pkgver%.*}
pkgrel=1
pkgdesc='The CMake toolsuite for building, testing and packaging software.'
arch=(x86_64 aarch64 riscv64 loongarch64)
depends=(openssl)
makedepends=(linux-headers)
url='https://cmake.org'
license=(BSD-3-Clause)
# 0001: Backport, link OpenGL::GLU against libOpenGL when using libglvnd
# https://gitlab.kitware.com/cmake/cmake/-/commit/8b9fe212a23d8aaf9ffb57e2678f83d985a604bf
source=("$url/files/v$_major_minor/$pkgname-$pkgver.tar.gz"
	"detect-eweOS.patch"
	"0001-FindOpenGL-Add-support-for-libOpenGL-to-OpenGL-GLU-imported-target.patch")
sha256sums=('643d30d1e939eaf827a9a8c4f1ec3ff67c2f6df9f8b90dc523f2c37eb545a2a7'
            '02c915139f6041e4fc93ed4e0a1bdd9f635eb92bd14efab234c9bd238730d9a8'
            'ec257cc94254d0036a25d52d4ab74f5ee1a52e57559c67baa0ab26fc45ebf31f')

prepare() {
  _patch_ "$pkgname-$pkgver"
}

build()
{
  cd "$pkgname-$pkgver"
  ./bootstrap --prefix=/usr
  make
}

package()
{
  cd "$pkgname-$pkgver"
  make DESTDIR="$pkgdir" install
  _install_license_ LICENSE.rst
}
