# Maintainer: Yukari Chiba <i@0x7f.cc>

pkgname=debugedit
pkgver=5.4
pkgrel=1
pkgdesc='Tool to mangle source locations in .debug files'
arch=('x86_64' 'aarch64' 'riscv64' 'loongarch64')
url='https://sourceware.org/debugedit/'
license=('GPL-3.0-or-later' 'GPL-2.0-or-later' 'LGPL-2.0-or-later')
depends=('libelf' 'xxhash' 'elfutils')
makedepends=('help2man')
# 0001: Downstream, musl does not provide <error.h>
# TODO: It should be upstreamed! See https://bugs.gentoo.org/714206
# 0002: Downstream, make find-debuginfo's gdb-add-index and dwz optional
source=(
  "https://sourceware.org/ftp/debugedit/${pkgver}/debugedit-${pkgver}.tar.xz"
  0001-fix-build-without-error-h.patch
  0002-make-gdb-add-index-and-dwz-optional.patch
)
sha512sums=('a5813796779f7a09c4845b4d995296692d88ab8fe889c7c97b1f868dec4b6f9c426bcb18dd051a6f49e2275d553374103460c1b700e78c4db7dc7eafd4c55342'
            'f739c5b8df1d9e0e01cb791ba4990b35eb1d5ea1a8cd0457c368857fd21eed52f60be9183648b1f0efd2fae7b27407bba19403816bbeab2d21c07ab13e536edc'
            'fb29861f26aa80bdf62f00d2bcce1e0c99cc806687904d8ed0151a670b3c7660f79b79c904682ba3a3a848ce558569acdd55de6cbea6c69ff8421c20fbda5847')

prepare() {
    _patch_ "debugedit-${pkgver}"
    cd "debugedit-${pkgver}"
    autoreconf -fiv
}

build() {
    cd "debugedit-${pkgver}"
    ./configure --prefix=/usr
    make
}

package() {
    cd "debugedit-${pkgver}"
    make DESTDIR="${pkgdir}" install
    _install_license_ "${srcdir}/debugedit-${pkgver}/COPYING" COPYING
    _install_license_ "${srcdir}/debugedit-${pkgver}/COPYING.LIB" COPYING.LIB
    _install_license_ "${srcdir}/debugedit-${pkgver}/COPYING3" COPYING3
}
