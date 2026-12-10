# Maintainer: Yukari Chiba <i@0x7f.cc>

pkgname=cmake
pkgver=4.5.1
_major_minor=${pkgver%.*}
pkgrel=2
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
sha256sums=('a79bf33cbe05686fdf79c2bbbcfe5e8e62ad16d3d540fa737cbedfeed41fb69e'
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
