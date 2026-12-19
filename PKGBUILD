# Maintainer: Weird Gumi <weirdgumi@tutamail.com>

_name=scikit-build-core
pkgname=python-$_name
pkgver=1.2.0
pkgrel=1
pkgdesc='A next generation Python CMake adaptor and Python API for plugins'
arch=(any)
url=https://scikit-build-core.readthedocs.io
license=(Apache-2.0)
depends=(cmake ninja python python-packaging python-pathspec)
optdepends=(
  'python-hatchling: for hatchling build backend support'
  'python-setuptools: for setuptools build backend support'
  'python-setuptools-scm: for setuptools-scm metadata support'
  'python-typing_extensions: for Python <3.11 compatibility'
)
makedepends=(python-build python-hatch-vcs python-installer)
source=($pkgname-$pkgver.tar.gz::https://github.com/scikit-build/$_name/archive/refs/tags/v$pkgver.tar.gz)
sha256sums=('e22b9b971a798d02030ed4cf227bc80a9e05c4283431e8ddd8f9761217e28d0b')

build() {
  cd $_name-$pkgver
  python -m build -wn
}

package() {
  cd $_name-$pkgver
  python -m installer -d "$pkgdir" dist/*.whl
  _install_license_ LICENSE
}
