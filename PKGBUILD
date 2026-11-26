# Maintainer: Yao Zi <ziyao@disroot.org>

pkgname=python-tempora
pkgver=5.8.1
pkgrel=1
pkgdesc='Objects and routines pertaining to date and time (tempora).'
url='https://github.com/jaraco/tempora'
arch=(any)
license=(MIT)
depends=(python python-jaraco.functools python-pytz python-dateutil)
makedepends=(python-build python-wheel python-installer python-setuptools
	     python-setuptools-scm git)
# checkdepends=(python-freezegun python-pytest python-pytest-freezegun)
source=("git+$url.git#tag=v$pkgver")
sha256sums=('cb786843522393e347ff29f2aebfd219619d447c72f9f591b44e841526a1907f')

prepare() {
	cd tempora
	# Bring back LICENSE, removed upstream in this commit.
	git revert -n 9a81db3c77bc106017dcd4b0853a5a94f43ae33c
}

build () {
	cd tempora
	# coherent.licensed is not packaged.
	python -m build --wheel --no-isolation --skip-dependency-check
}

check() {
	cd tempora
	# FIXME: missing python-pytest-freezegun
	# pytest -v
}

package() {
	cd tempora
	python -m installer --destdir $pkgdir dist/*.whl
	_install_license_ LICENSE
}
