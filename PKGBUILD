# Maintainer: Ziyao <ziyao@disroot.org>

pkgname=libgcrypt
pkgver=1.12.5
pkgrel=1
pkgdesc='A general purpose cryptographic library originally based on code from GnuPG.'
arch=(x86_64 aarch64 riscv64 loongarch64)
url="https://gnupg.org/software/$pkgname"
license=(GPL-2.0-or-later LGPL-2.1-or-later GPL-3.0-or-later)
depends=('musl' 'libgpg-error')
source=("https://gnupg.org/ftp/gcrypt/libgcrypt/libgcrypt-$pkgver.tar.bz2")
sha256sums=('e44f3071bd66b6b06b7982af42bef28001984f7ea240f9fa74b575202686cbdd')

prepare() {
  cd $pkgname-$pkgver
  autoreconf -fiv
}

build() {
  cd $pkgname-$pkgver
  ./configure --prefix=/usr
  make
}

package() {
  cd $pkgname-$pkgver
  make DESTDIR="$pkgdir" install
}

check() {
  cd $pkgname-$pkgver
  make check
}
