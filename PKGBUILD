# Maintainer: Yao Zi <me@ziyao.cc>

pkgname=hyphen
pkgver=2.8.10
pkgrel=1
pkgdesc='Library for high quality hyphenation and justification'
url='https://github.com/hunspell/hyphen'
arch=(x86_64 aarch64 riscv64 loongarch64)
license=('GPL-2.0-or-later OR LGPL-2.1-or-later OR MPL-1.1')
depends=(perl)
provides=(libhyphen.so)
source=("https://github.com/hunspell/hyphen/releases/download/v$pkgver/hyphen-$pkgver.tar.gz")
sha256sums=('a51c876e588108695e88450310d9b3ea9d94d30bcd455c9a2bad2ffed09c1160')

prepare() {
	cd "$pkgname-$pkgver"

	autoreconf -fiv
}

build() {
	cd "$pkgname-$pkgver"

	./configure --prefix=/usr
	make
}

check() {
	cd "$pkgname-$pkgver"

	make check
}

package() {
	cd "$pkgname-$pkgver"

	make install DESTDIR="$pkgdir"
	_install_license_ COPYING	COPYING
	_install_license_ COPYING.LGPL	COPYING-LGPL
	_install_license_ COPYING.MPL	COPYING-MPL
}
