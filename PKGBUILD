# Maintainer: Yao Zi <me@ziyao.cc>

pkgname=pdfio
pkgver=1.6.7
pkgrel=1
pkgdesc='C library for reading and writing PDF files'
url='https://github.com/michaelrsweet/pdfio'
arch=(x86_64 aarch64 riscv64 loongarch64)
license=(Apache-2.0)
depends=(musl libpng zlib-ng)
source=("https://github.com/michaelrsweet/pdfio/releases/download/v$pkgver/pdfio-$pkgver.tar.gz")
sha256sums=('4ca478ed8399ec0176b7cb849fd9c368305f357a985d44301d669170496e432a')

build() {
	cd "$pkgname-$pkgver"

	./configure --prefix=/usr \
		--enable-libpng		\
		--enable-shared
	make
}

check() {
	cd "$pkgname-$pkgver"

	make test
}

package() {
	cd "$pkgname-$pkgver"

	make install DESTDIR="$pkgdir"
	_install_license_ LICENSE
}
