# Maintainer: Weird Gumi <weirdgumi@tutamail.com>

pkgbase=librime
pkgname=($pkgbase $pkgbase-doc)
pkgver=1.18.0
pkgrel=1
pkgdesc='Rime Input Method Engine'
arch=(x86_64 aarch64 riscv64 loongarch64)
url=https://rime.im
license=(BSD-3-Clause)
depends=(boost-libs leveldb libmarisa llvm-libs musl opencc yaml-cpp)
makedepends=(cmake boost doxygen googletest ninja)
# 0001: Backport, fix no_logging build
# https://github.com/rime/librime/commit/1e3ac195f8dce10dd33a8e305f414a1c11b68d44
source=($pkgbase-$pkgver.tar.gz::https://github.com/rime/$pkgbase/archive/refs/tags/$pkgver.tar.gz
  0001-fix-no-logging-build.patch)
sha256sums=('5768b3ac14b9b033891771d48d78fdb399860672cb864a937c5a1050068ab72c'
            '8fcc77c52b4106c40cbdf1e0925e73152ea51dc20cf0de1300b55b33a870e961')

prepare() {
  _patch_ $pkgbase-$pkgver
}

build() {
  local cmake_vars=(
    CMAKE_INSTALL_PREFIX=/usr
    ENABLE_LOGGING=OFF
  )
  cmake -S $pkgbase-$pkgver -B build ${cmake_vars[@]/#/-D} -G Ninja -Wno-dev
  cmake --build build

  cd $pkgbase-$pkgver/doc
  doxygen Doxyfile
}

check() {
  ctest --output-on-failure --test-dir build
}

package_librime() {
  provides=($pkgname.so)

  DESTDIR="$pkgdir" cmake --install build
  _install_license_ $pkgbase-$pkgver/LICENSE
}

package_librime-doc() {
  pkgdesc+=' (Documentation)'

  install -Dm644 -t "$pkgdir"/usr/share/doc/$pkgbase $pkgbase-$pkgver/doc/html/*
}
