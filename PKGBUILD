# Maintainer: Yukari Chiba <i@0x7f.cc>

pkgname=zziplib
pkgver=0.13.81
pkgrel=1
pkgdesc="A lightweight library that offers the ability to easily extract data from files archived in a single zip file"
arch=(x86_64 aarch64 riscv64 loongarch64)
url="https://github.com/gdraheim/zziplib"
license=('LGPL-2.1-or-later')
depends=('musl' 'zlib')
makedepends=('python' 'xmlto' 'zip' 'cmake' 'ninja')
# 0001: Downstream, fix PATH_MAX lookup on musl
# TODO: It should be upstreamed; zzip/file.h is internal and does not define PATH_MAX
source=(
  $pkgname-$pkgver.tar.gz::"https://github.com/gdraheim/zziplib/archive/v$pkgver.tar.gz"
  0001-unzip-mem-use-zzip-param-header.patch
)
sha512sums=('e2c13a006bd97bffb8595a97ff24babddf6bb9363a0ca9816337193b1be24869b96ae263b44fd0e0475ccb88e00847f9fbcad391a38d700f53c471d5a93f651e'
            'f0ecd443cec1ceffcb3f6f316f3997c7e88a486a56f4688e6e88e9b551a636346fd450fae3d9cab89a4aeec3ab65ee451014f0c8c1c7fc29cf3c2eb105e2092c')

prepare() {
  _patch_ "$pkgname-$pkgver"
}

build() {
  cmake -S ${pkgname}-${pkgver} -B build -G Ninja \
    -DCMAKE_INSTALL_PREFIX=/usr \
    -DZZIPDOCS=OFF \
    -DZZIP_TESTCVE=OFF
  cmake --build build
}

check() {
  cmake --build build -t tests
}

package() {
  DESTDIR="${pkgdir}" cmake --install build
}
