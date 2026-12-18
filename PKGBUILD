# Maintainer: Yao Zi <ziyao@disroot.org>

pkgname=python-docutils
_pyname=${pkgname#*-}
pkgver=0.23.2
pkgrel=1
pkgdesc='An open-source text processing system for processing plaintext documentation into useful formats'
url='https://docutils.sourceforge.io/'
arch=(any)
license=('LicenseRef-Public-Domain' 'BSD-2-Clause')
depends=(python)
optdepends=('python-pygments: for syntax highlighting'
            'python-typing_extensions: for type checking')
makedepends=(python-build python-installer python-setuptools python-flit-core)
checkdepends=(python-pytest)
source=("https://files.pythonhosted.org/packages/source/d/docutils/docutils-$pkgver.tar.gz")
sha256sums=('fec9e0c783ddf63dd47727924e28382f5ba2ceae089eb68f150781cd8c4a8bee')

build () {
	cd $_pyname-$pkgver
	python -m build --wheel --no-isolation --skip-dependency-check
}

# missing python-pillow
# check() {
#	cd $_pyname-$pkgver
#	pytest -v
# }

package() {
	cd $_pyname-$pkgver
	python -m installer --destdir "$pkgdir" dist/*.whl
	_install_license_ COPYING.rst COPYING.rst
	_install_license_ licenses/BSD-2-Clause.rst BSD-2-Clause.rst
}
