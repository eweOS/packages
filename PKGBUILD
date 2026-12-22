# Maintainer: Yukari Chiba <i@0x7f.cc>
# Contributor: Aleksana QwQ <me@aleksana.moe>

pkgname=libgit2
pkgver=2.0.0
pkgrel=1
epoch=1
pkgdesc="A linkable library for Git"
arch=(x86_64 aarch64 riscv64 loongarch64)
url="https://libgit2.org"
license=('GPL-2.0-only WITH GCC-exception-2.0')
depends=(libssh2 llhttp musl openssl pcre2 zlib)
makedepends=(cmake python)
provides=(libgit2.so)
source=(
  $pkgname-$pkgver.tar.gz::https://github.com/$pkgname/$pkgname/archive/v$pkgver.tar.gz
)
sha512sums=('950697871777ad138f2c039d7b1f033cd7e5ed3a976c23afab314df04241887f49f052764f1445606b5584a9e5b3edc95360af151a6f162a300c45920ff8fdc7')

build()
{
  cmake -DCMAKE_INSTALL_PREFIX=/usr \
    -DCMAKE_INSTALL_LIBDIR=/usr/lib \
    -DCMAKE_BUILD_TYPE=None \
    -DUSE_HTTP_PARSER=llhttp \
    -DUSE_HTTPS=OpenSSL \
    -DREGEX_BACKEND=pcre2 \
    -DUSE_SSH=ON \
    -DUSE_THREADS=ON \
    -Wno-dev \
    -B build \
    -S $pkgname-$pkgver
  cmake --build build
}

check()
{
  # NOTE: disable tests requiring the internet and relying on non-existent resources
  # clone::nonetwork::bad_urls attempts git:// connections and hangs when port 9418 is filtered
  (
    cd build/tests/libgit2
    ../../libgit2_tests -xonline -xclone::nonetwork
  )
  (
    cd build/tests/util
    ../../util_tests
  )
}

package()
{
  DESTDIR="$pkgdir" cmake --install build
  cd $pkgname-$pkgver
  install -vDm 644 AUTHORS README.md -t "$pkgdir/usr/share/doc/$pkgname"
  _install_license_ COPYING
}
