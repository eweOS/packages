# Maintainer: Yukari Chiba <i@0x7f.cc>

pkgname=python-idna
pkgver=3.21
pkgrel=1
pkgdesc="Internationalized Domain Names in Applications (IDNA)"
arch=('any')
license=('BSD-3-Clause')
url="https://github.com/kjd/idna"
depends=('python')
makedepends=('python-build' 'python-installer' 'python-flit-core')
checkdepends=('python-pytest' 'python-hypothesis')
source=("https://github.com/kjd/idna/archive/v$pkgver/$pkgname-$pkgver.tar.gz")
sha512sums=('4caee40dbc6f557c8c0e7c547ff4064e29516a12cf041d98debf72f3dd0bc2d68c05b83cf513b44071b9414665627d462fc04425bff72d773bdb69712da32f23')

build() {
   cd idna-$pkgver
   python -m build --no-isolation --wheel
}

check() {
   cd idna-$pkgver
   pytest -v
}

package() {
   cd idna-$pkgver
   python -m installer --destdir="$pkgdir" dist/*.whl
   _install_license_ LICENSE.md
}

