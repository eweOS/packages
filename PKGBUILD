# Maintainer: Yukari Chiba <i@0x7f.cc>

pkgname=python-babel
pkgver=2.19.0
# See the number here
# https://github.com/python-babel/babel/blob/master/scripts/download_import_cldr.py
_cldr=49
pkgrel=1
pkgdesc="A collection of tools for internationalizing Python applications"
url="http://babel.pocoo.org/"
license=('BSD-3-Clause')
arch=('any')
depends=('python')
makedepends=('python-build' 'python-hatchling' 'python-installer' 'python-wheel')
checkdepends=('python-pytest' 'python-freezegun')
noextract=("cldr-common-$_cldr.zip" "cldr-exemplars-delta-$_cldr.zip")
source=("$pkgname-$pkgver.tar.gz::https://github.com/python-babel/babel/archive/v$pkgver.tar.gz"
        "cldr-common-$_cldr.zip::https://unicode.org/Public/cldr/$_cldr/cldr-common-$_cldr.zip"
        "cldr-exemplars-delta-$_cldr.zip::https://unicode.org/Public/cldr/$_cldr/cldr-exemplars-delta-$_cldr.zip")
sha256sums=('68f863ec6d7335f6df133f4aa94e0fd284489224c1b5f600d64fde403079c2df'
            '78403d8d6fb1fed6e208bf9001bf5be00bb5abfd9f8110dae062bf49309d6a89'
            '431005849467937da777c8ee70009a8d45042fcd5a25e9e5b432b50d081d8c67')

prepare() {
  cp "$srcdir"/cldr-common-$_cldr.zip "$srcdir"/cldr-exemplars-delta-$_cldr.zip babel-$pkgver/cldr/
}

build(){
  cd "babel-$pkgver"
  python scripts/download_import_cldr.py
  python -m build --wheel --no-isolation --skip-dependency-check
}

check(){
  cd "babel-$pkgver"
  # the tests fail if running in the wrong timezone:
  # https://github.com/python-babel/babel/issues/757
  TZ=UTC pytest -k 'not test_setuptools_commands'
}

package_python-babel() {
  cd "babel-$pkgver"
  python -m installer --destdir="$pkgdir" dist/*.whl
  _install_license_ LICENSE
}
