# Maintainer: Weird Gumi <weirdgumi@tutamail.com>

pkgname=lapce
pkgver=0.4.6
pkgrel=3
pkgdesc='Lightning-fast and Powerful Code Editor'
arch=(x86_64 aarch64 riscv64 loongarch64)
url=https://lap.dev/lapce
license=(Apache-2.0)
depends=(
  fontconfig
  libdrm
  libgit2
  libssh2
  llhttp
  llvm-libs
  libxkbcommon
  musl
  openssl
  pcre2
  wayland
  zlib-ng
  zstd
)
makedepends=(cargo desktop-file-utils)
# 0001: Backport, extend RISC-V libcall trampoline jump distance in wasmtime-runtime 14.0.2
# https://github.com/bytecodealliance/wasmtime/commit/de101ad2e8ae1c92266182741973cf4258744dd4
source=(
  $pkgname-$pkgver.tar.gz::https://github.com/$pkgname/$pkgname/archive/refs/tags/v$pkgver.tar.gz
  0001-riscv64-extend-trampoline-jump-distance.patch
)
sha256sums=('c6790771ed0af5e242d2410d930197412af4c21c07a5a33ae5d6ac596ca7380a'
            '604e14f01893f0325e04e7e6cd73dd813c0541cf07398210f1a01c72ca020d7a')

prepare() {
  cd $pkgname-$pkgver
  # To support ZSTD_SYS_USE_PKG_CONFIG.
  cargo update --precise 2.0.5+zstd.1.5.2 zstd-sys@2.0.1+zstd.1.5.2
  cargo fetch --target $RUSTHOST --locked
  # 0001 patches the fetched wasmtime-runtime crate, not the lapce source tree.
  local crate_dir=("${CARGO_HOME:-$HOME/.cargo}"/registry/src/*/wasmtime-runtime-14.0.2)
  if ! patch -d "${crate_dir[0]}" -Np3 -R --dry-run -s \
    -i "$srcdir/0001-riscv64-extend-trampoline-jump-distance.patch" >/dev/null 2>&1; then
    patch -d "${crate_dir[0]}" -Np3 -i "$srcdir/0001-riscv64-extend-trampoline-jump-distance.patch"
  fi
}

build() {
  cd $pkgname-$pkgver
  local cargo_env=(
    OPENSSL_NO_VENDOR=1
    RELEASE_TAG_NAME=v$pkgver
    ZSTD_SYS_USE_PKG_CONFIG=1
  )
  env ${cargo_env[@]} cargo build --no-default-features --release --frozen
}

package() {
  cd $pkgname-$pkgver
  install -Dt "$pkgdir"/usr/bin target/release/$pkgname{,-proxy}

  cd extra
  local _name=dev.$pkgname.$pkgname
  desktop-file-install --dir "$pkgdir"/usr/share/applications linux/$_name.desktop
  install -Dm644 -t "$pkgdir"/usr/share/metainfo linux/$_name.metainfo.xml
  install -Dm644 images/logo.png "$pkgdir"/usr/share/pixmaps/$_name.png
  install -Dm644 images/logo_color.svg "$pkgdir"/usr/share/icons/hicolor/scalable/apps/$_name.svg
}
