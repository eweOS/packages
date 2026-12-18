# Maintainer: Aleksana QwQ <me@aleksana.moe>

pkgname=signify
pkgver=33
pkgrel=1
pkgdesc='OpenBSD tool to signs and verify signatures on files'
url='https://codeberg.org/aperezdc/signify'
arch=(x86_64 aarch64 riscv64 loongarch64)
license=('ISC')
depends=('musl' 'libbsd')
makedepends=('bsd-compat-headers')
source=("$url/releases/download/v${pkgver}/$pkgname-$pkgver.tar.xz")
sha512sums=('e58cc314c19553cd8d02a64c50ece38f3159bba7fb4e58c2d736593a475995a6e5f1c7da45a649e17e88b76246cb307377689caa16b5b186b674be3e57d04a76')

build()
{
  cd ${pkgname}-${pkgver}
  make -j1 EXTRA_CFLAGS="${CFLAGS}" EXTRA_LDFLAGS="${LDFLAGS}"
}

check()
{
  cd ${pkgname}-${pkgver}
  # need coreutils sha256sum
  #make check
}

package()
{
  cd ${pkgname}-${pkgver}
  make PREFIX=/usr \
    DESTDIR="${pkgdir}" \
    GIT_TAG='' install

  install -Dm644 COPYING $pkgdir/usr/share/licenses/$pkgname/COPYING
}
