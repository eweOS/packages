# Maintainer: Yukari Chiba <i@0x7f.cc>

_name=sphinxcontrib-jsmath
pkgname=python-sphinxcontrib-jsmath
pkgver=2.0.0
pkgrel=1
pkgdesc='Sphinx extension which renders display math in HTML via JavaScript'
arch=('any')
url=https://github.com/sphinx-doc/sphinxcontrib-jsmath
license=('BSD-2-Clause')
depends=('python')
makedepends=('python-build' 'python-installer' 'python-flit-core')
source=("$pkgname-$pkgver.tar.gz::$url/archive/refs/tags/$pkgver.tar.gz")
sha256sums=('8a516a2b572649204bb22f20dbdb27f5d5f8f167dc741efb865b2d473684ebcb')

build() {
  cd $_name-$pkgver
  python -m build --wheel --skip-dependency-check --no-isolation
}

package() {
  cd $_name-$pkgver
  python -m installer --destdir="$pkgdir" dist/*.whl

  _install_license_ LICENCE.rst
}
