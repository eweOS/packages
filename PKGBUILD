# Maintainer: Yukari Chiba <i@0x7f.cc>

pkgname=namcap
pkgver=3.6.0
pkgrel=1
pkgdesc='A Pacman package analyzer'
arch=(any)
url="https://gitlab.archlinux.org/pacman/$pkgname"
license=(GPL-2.0-or-later)
depends=(licenses
         pkgconf
         pyalpm
         python
         python-license-expression
         python-pyelftools)
checkdepends=(python-pytest)
makedepends=(python-build python-installer python-wheel python-setuptools)
_commit=df90ba2d84f220d672f0b3fb7dc4a1acaf2aebbb
_archive="$pkgname-$_commit"
source=("$pkgname-$pkgver.tar.gz::https://github.com/eweOS/$pkgname/archive/$_commit.tar.gz")
sha256sums=('b1a1b9eef5a6319a5153ccc2b2382107418b146568c513e977661b84097659f6')

build() {
  cd "$_archive"
  python -m build -wn
}

check() {
  cd "$_archive"
  env PARSE_PKGBUILD_PATH="$PWD" PATH="$PWD/scripts:$PATH" pytest
}

package() {
  cd "$_archive"
  python -m installer -d "$pkgdir" dist/*.whl
  local site_packages="$(python -c "import site; print(site.getsitepackages()[0])")"
  mv "$pkgdir/"{"$site_packages/usr/share",usr}
  rmdir "$pkgdir/$site_packages/usr"
}
