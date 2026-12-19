# Maintainer: Yukari Chiba <i@0x7f.cc>
# Contributor: Aleksana QwQ <me@aleksana.moe>

pkgname=libgit2
pkgver=1.9.8
pkgrel=1
epoch=1
pkgdesc="A linkable library for Git"
arch=(x86_64 aarch64 riscv64 loongarch64)
url="https://libgit2.org"
license=('GPL-2.0-only WITH GCC-exception-2.0')
depends=(llhttp musl openssl pcre2 zlib)
makedepends=(cmake libssh2 python)
provides=(libgit2.so)
source=(
  $pkgname-$pkgver.tar.gz::https://github.com/$pkgname/$pkgname/archive/v$pkgver.tar.gz
)
sha512sums=('126f117ba5d360654cb8128e8c56ef3c2157b1731d7ca5f5ff077dbb0543446741fb8879c8c3c65a71f6669d6ea8b845de3c9d8c446681d0adf054bf3502b9a6')

build()
{
  cmake -DCMAKE_INSTALL_PREFIX=/usr \
    -DCMAKE_INSTALL_LIBDIR=/usr/lib \
    -DCMAKE_BUILD_TYPE=None \
    -DUSE_HTTP_PARSER=llhttp \
    -DUSE_HTTPS=OpenSSL \
    -DREGEX_BACKEND=pcre2 \
    -DUSE_SSH=ON \
    -DTHREADSAFE=ON \
    -Wno-dev \
    -B build \
    -S $pkgname-$pkgver
  cmake --build build
}

check()
{
  # NOTE: disable tests requiring the internet and relying on non-existent resources
  ctest --test-dir build \
    --output-on-failure \
    -E "auth_clone|online|proxy|ssh|"
}

package()
{
  DESTDIR="$pkgdir" cmake --install build
  cd $pkgname-$pkgver
  install -vDm 644 AUTHORS README.md -t "$pkgdir/usr/share/doc/$pkgname"
  _install_license_ COPYING
}
