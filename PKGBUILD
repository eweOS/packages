# Maintainer: Yukari Chiba <i@0x7f.cc>

pkgname=lmdb
pkgver=1.0.4
pkgrel=1
pkgdesc="Symas Lightning Memory-Mapped Database"
arch=(x86_64 aarch64 riscv64 loongarch64)
url="https://symas.com/lmdb"
license=('custom:OpenLDAP')
depends=('musl')
makedepends=('git')
options=('!emptydirs')
source=("git+https://git.openldap.org/openldap/openldap.git#tag=LMDB_$pkgver"
        lmdb.pc)
sha512sums=('12f9ccfd9350b833700f5bb8e967407b2d468b0e2685d57aec8f8f7c040bdebee5910705d91f2d77863d9c32de7e6ab404b6f31b6f6c269501ffbb1cd5aa6f63'
            '0349d4b08a1f93fe338d8f8e3e5a83e24211a46f999fe529bc1ac49c8c4975559d95a548c203d9427e3f82d62e934ba3cd1be6f734f9b9405b2a26477be4ed33')

prepare() {
  sed -e "s|@PKGVER@|$pkgver|" -i lmdb.pc
}

build() {
  cd openldap/libraries/liblmdb
  make CFLAGS="$CFLAGS" CPPFLAGS="$CPPFLAGS" LDFLAGS="$LDFLAGS" prefix=/usr
}

check() {
  cd openldap/libraries/liblmdb
  make test
}

package() {
  cd openldap/libraries/liblmdb
  install -dm755 "$pkgdir"/usr/{bin,lib,include,man/man1,share}
  make DESTDIR="$pkgdir" prefix=/usr install

  mv "$pkgdir"/usr/man "$pkgdir"/usr/share/man

  install -Dm644 LICENSE -t "$pkgdir"/usr/share/licenses/$pkgname/
  install -Dm644 "$srcdir"/lmdb.pc -t "$pkgdir"/usr/lib/pkgconfig/
}
