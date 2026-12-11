# Maintainer: Weird Gumi <weirdgumi@tutamail.com>

pkgname=shadow
pkgver=0.6.0
pkgrel=1
pkgdesc='Memory-safe Rust reimplementation of Linux shadow-utils'
arch=(x86_64 aarch64 riscv64 loongarch64)
url=https://uutils.org/shadow
license=(MIT)
depends=(llvm-libs musl pam)
makedepends=(cargo go-md2man)
# 0001: From downstream.
source=(
  $pkgname-$pkgver.tar.gz::https://github.com/uutils/$pkgname/archive/refs/tags/$pkgver.tar.gz
  0001-dont-rebuild-during-install.patch
  {common,login,passwd}.pam
)
sha256sums=(
  8f7946cc4ee0709d0946a8f5dea65c4b691b214ee2d5bf5d02822153d13787fc
  45c5052a061d2cfef9e737e792c0716dd9d01c9d94021116579b5f3a9f57a978
  8e6f6cd197c7ee0a0e1b17cc667436fdb319f89620ce1fdd01668779a481c085
  19edafa9fc13b3d96ac0f134dd6f0ba0008339d510724e50f20c507cc537fb6e
  7d3735b58a9b425d4fa88d260f51852a3534f1232150e5a07156b918ae9c8eda
)

prepare() {
  _patch_ $pkgname-$pkgver

  cd $pkgname-$pkgver
  cargo fetch --target $RUSTHOST --locked
}

build() {
  cd $pkgname-$pkgver
  cargo build --workspace --exclude uu_shadow --features pam --release --frozen
  cargo build --release --bin shadow-rs-completions --features completions --frozen
}

check() {
  cd $pkgname-$pkgver
  cargo build --workspace --exclude uu_shadow --features pam --release --frozen
}

package() {
  install -Dm644 common.pam "$pkgdir"/etc/pam.d/chfn
  install -Dm644 common.pam "$pkgdir"/etc/pam.d/chsh
  install -Dm644 login.pam "$pkgdir"/etc/pam.d/login
  install -Dm644 passwd.pam "$pkgdir"/etc/pam.d/passwd

  cd $pkgname-$pkgver
  make DESTDIR="$pkgdir" BINDIR=/usr/bin SBINDIR=/usr/bin install

  for command in "$pkgdir"/usr/bin/*; do
    command=${command##*/}
    install -Dm644  <(target/release/shadow-rs-completions --shell bash $command) "$pkgdir"/usr/share/bash-completion/completions/$command
    install -Dm644 <(target/release/shadow-rs-completions --shell zsh $command) "$pkgdir"/usr/share/zsh/site-functions/_$command
    install -Dm644 <(target/release/shadow-rs-completions --shell fish $command) "$pkgdir"/usr/share/fish/vendor_completions.d/$command.fish
  done

  for manual in docs/man/*.1.md; do install -Dm644 <(go-md2man -in $manual) "$pkgdir"/usr/share/man/man1/$(basename $manual .md); done
  for manual in docs/man/*.8.md; do install -Dm644 <(go-md2man -in $manual) "$pkgdir"/usr/share/man/man8/$(basename $manual .md); done

  _install_license_ LICENSE
}
