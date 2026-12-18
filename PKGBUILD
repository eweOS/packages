# Maintainer: Yukari Chiba <i@0x7f.cc>

pkgname=mpc
pkgver=0.36
pkgrel=1
pkgdesc="Minimalist command line interface to MPD"
arch=(x86_64 aarch64 riscv64 loongarch64)
url="https://www.musicpd.org/clients/mpc/"
license=(GPL-2.0-or-later)
makedepends=(
  libmpdclient
  meson
  rsync
)
source=("https://www.musicpd.org/download/$pkgname/${pkgver%.*}/$pkgname-$pkgver.tar.xz")
sha512sums=('1af77ab96c25e7f69afee544d4525d827faf6c67eb893132e0e1875dba999d34b8a5dfbb68efe29a8922ac83061aaaccf84bdd6da07ef3498e2965df0fb1580f')

build() {
  ewe-meson build "$pkgname-$pkgver" -D documentation=disabled
  meson compile -C build
}

package() {
  depends+=(
    libmpdclient libmpdclient.so
  )

  meson install -C build --destdir "$pkgdir"
  install -vDm 644 "$pkgname-$pkgver/contrib/mpc-completion.bash" "$pkgdir/usr/share/bash-completion/completions/mpc"
}

