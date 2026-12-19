# Maintainer: Yukari Chiba <i@0x7f.cc>

pkgname=libglvnd
pkgver=1.7.1
pkgrel=1
pkgdesc="The GL Vendor-Neutral Dispatch library"
arch=(x86_64 aarch64 riscv64 loongarch64)
url="https://gitlab.freedesktop.org/glvnd/libglvnd"
license=('MIT')
depends=('musl')
makedepends=('python' 'meson')
optdepends=('mesa: An open-source implementation of graphics and computation APIs')
provides=('libgl' 'libegl' 'libgles')
source=("$url/-/archive/v$pkgver/libglvnd-v$pkgver.tar.gz")
sha512sums=('9b64cf0a09a6b02f93e9d6a4eb610dc37375eb47df240f3383bf709a10b2e68333a4e5af58257942776b439e3c0a2faf831f38ead5e7d9c1c538e5f6eb59432f')

build()
{
  local meson_options=(
    "x11=disabled"
    "glx=disabled"
  )

  case $CARCH in
    riscv64 | loongarch64)
      meson_options+=("asm=disabled")
      ;;
  esac

  ewe-meson $pkgname-v$pkgver build \
    "${meson_options[@]/#/-D}"
  meson compile -C build
}

package()
{
  meson install -C build --destdir "$pkgdir"
  sed -ne 325,348p $pkgname-v$pkgver/README.md | _install_license_ /dev/stdin
}
