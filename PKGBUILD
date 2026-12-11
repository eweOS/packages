# Maintainer: Weird Gumi <weirdgumi@tutamail.com>

pkgname=pnpm
pkgver=12.29.0
pkgrel=1
pkgdesc='Fast, disk space efficient package manager'
arch=(x86_64 aarch64 riscv64 loongarch64)
url=https://pnpm.io
license=(MIT)
depends=(llvm-libs musl sh sqlite zstd)
makedepends=(cargo git npm)
# 0001: From downstream. Disable sha2/asm on aarch64; -march=armv8-a overrides sha2-asm's +crypto.
source=(
  $pkgname-$pkgver.tar.gz::https://github.com/pnpm/pnpm/archive/refs/tags/v$pkgver.tar.gz
  0001-aarch64-gate-sha2-asm.patch
)
sha256sums=(
  b625af82df0424c4e5ce68de25417c2b35de4fba5980d70112e00bac04a2f946
  8deb71512ee12c74ad5ce7944ebd3021346f5a7c7dea7bbd9c63edfc822e6a7d
)

prepare() {
  [[ $CARCH == aarch64 ]] && _patch_ $pkgname-$pkgver

  npm install enhanced-resolve esbuild

  cd $pkgname-$pkgver
  node pnpm/esm-loader/scripts/bundle-runtime.mjs

  local flag
  [[ $CARCH != aarch64 ]] && flag=--locked
  cargo fetch --target $RUSTHOST $flag
}

build() {
  cd $pkgname-$pkgver
  local cargo_env=(
    LIBSQLITE3_SYS_USE_PKG_CONFIG=1
    ZSTD_SYS_USE_PKG_CONFIG=1
  )
  local flag=--frozen
  [[ $CARCH == aarch64 ]] && flag=--offline
  env ${cargo_env[@]} cargo build --package $pkgname-cli --bin $pkgname --release $flag
}

package() {
  cd $pkgname-$pkgver
  _install_license_ LICENSE

  cd target/release
  install -Dt "$pkgdir"/usr/bin $pkgname

  install -Dm644 <(./pnpm completion bash) "$pkgdir"/usr/share/bash-completion/completions/$pkgname
  install -Dm644 <(./pnpm completion fish) "$pkgdir"/usr/share/fish/vendor_completions.d/$pkgname.fish
  install -Dm644 <(./pnpm completion zsh) "$pkgdir"/usr/share/zsh/site-functions/_$pkgname

  install -Dm755 <(echo -e '#!/usr/bin/env sh\nexec /usr/bin/pnpm dlx "$@"') "$pkgdir"/usr/bin/pnpx

  ln -s pnpm "$pkgdir"/usr/bin/pn
  ln -s pnpx "$pkgdir"/usr/bin/pnx
}
