# Maintainer: Aleksana QwQ <me@aleksana.moe>
# Contributor: Felix Yan <felixonmars@gmail.com>
# Contributor: Kevin Piche <kevin@archlinux.org>
# Contributor: Manolis Tzanidakis

pkgname=perl-timedate
pkgver=2.38
pkgrel=1
pkgdesc="Date formating subroutines"
arch=('any')
license=('GPL-1.0-or-later' 'Artistic-1.0-Perl')
url="https://search.cpan.org/dist/TimeDate/"
depends=('perl')
checkdepends=('tzdata')
provides=('timedate')
options=('!emptydirs')
# 0001: Backport, use an explicit EST5EDT rule so musl reads January as EST
# https://github.com/cpan-authors/TimeDate/pull/177
source=(
  "https://www.cpan.org/authors/id/A/AT/ATOOMIC/TimeDate-$pkgver.tar.gz"
  "0001-use-explicit-EST5EDT-rule.patch"
)
sha512sums=('b7eddf2fbefa4817e2b33be29b91529e2191cee413f0649a65afac10cd5d1cbdc9e04095c95eb9906903feb8d2185ec09a36155a41731f9b6c1cf37e9f8a729a'
            '7ed57215dc5de2cc24effd5fdfe2f354b24feb24cd27355a24075f0bdccceba324678f1c89feafcf9bba79a27398fb796b16787b68e8b8d8e2332062b272ebc5')

prepare() {
  _patch_ "TimeDate-$pkgver"
}

build() {
  cd TimeDate-$pkgver
  perl Makefile.PL INSTALLDIRS=vendor
  make
}

check() {
  cd TimeDate-$pkgver
  make test
}

package() {
  cd TimeDate-$pkgver
  make install DESTDIR="$pkgdir"
}
