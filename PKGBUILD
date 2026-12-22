# Maintainer: Yukari Chiba <i@0x7f.cc>

pkgname=procps-ng
pkgver=4.0.8
pkgrel=1
pkgdesc='Utilities for monitoring your system and its processes'
arch=('x86_64' 'aarch64' 'riscv64' 'loongarch64')
url='https://gitlab.com/procps-ng/procps'
license=('GPL-2.0-or-later' 'LGPL-2.1-or-later')
depends=('ncurses' 'utmps')
makedepends=('linux-uapi-headers')
checkdepends=('dejagnu')
provides=('libproc2.so')
options=('!emptydirs')
# 0001: Downstream, use libutmps directly in procps_users() because musl
#       provides utmp stubs that can hide the missing linkage.
source=(
  "https://downloads.sourceforge.net/project/procps-ng/Production/procps-ng-${pkgver}.tar.xz"
  "0001-use-libutmps-for-procps-users.patch"
)
sha256sums=('a809a371a568a35d7d827ab585061e0cea344b2967c3af864cfd3d3ba3c2d0b3'
            '40470030c86c9d69aa1f1770503cb7528f89b57cc029c845ccbce7c43ece8adc')

prepare() {
  _patch_ "$pkgname-$pkgver"
}

build() {
  cd "$pkgname-$pkgver"
  LDFLAGS="$LDFLAGS -Wl,--push-state -Wl,--no-as-needed -lutmps -Wl,--pop-state" \
    ./configure \
      --prefix=/usr \
      --sbindir=/usr/bin \
      --libdir=/usr/lib \
      --libexecdir=/usr/lib \
      --sysconfdir=/etc \
      --localstatedir=/var \
      --enable-watch8bit \
      --disable-modern-top \
      --disable-kill \
      --disable-nls \
      --disable-static
  make
}

check() {
  cd "$pkgname-$pkgver"
  make check
}

package() {
  cd "$pkgname-$pkgver"
  make DESTDIR="$pkgdir" install

  # remove commands provided by busybox
  rm "$pkgdir"/usr/bin/{free,pgrep,pidof,pkill,ps,pwdx,sysctl,top,uptime,vmstat,w,watch}

  _install_license_ "$srcdir/$pkgname-$pkgver/COPYING" COPYING
  _install_license_ "$srcdir/$pkgname-$pkgver/COPYING.LIB" COPYING.LIB
}
