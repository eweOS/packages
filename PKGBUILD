# Maintainer: Yao Zi <ziyao@disroot.org>

pkgbase=wlroots0.20
pkgname=(wlroots0.20-devel wlroots0.20)
pkgver=0.20.3
pkgrel=2
pkgdesc='Modular Wayland compositor library'
license=('MIT')
url='https://gitlab.freedesktop.org/wlroots/wlroots'
arch=(x86_64 aarch64 riscv64 loongarch64)
makedepends=('flex' 'linux-headers' 'meson' 'wayland-protocols' 'hwdata'
	     'libinput' 'seatd' 'libudev-zero' 'libxkbcommon' 'libgles' 'mesa'
	     'libegl' 'pixman' 'wayland' 'libdisplay-info' 'lcms2' 'libliftoff'
	     'libdrm')
# 0001: Backport, add libinput 1.33 switch support, upstream commit 34faf7a8f485
# https://gitlab.freedesktop.org/wlroots/wlroots/-/commit/34faf7a8f48513729856b505324b9dcefc5247c9
source=(
    "$url/-/releases/$pkgver/downloads/wlroots-$pkgver.tar.gz"
    "0001-backend-libinput-add-support-for-v1.33.patch"
)
sha256sums=('461111b1642392c274d09b661147ed53e71e557c096ff63c9ff1ee1831b9fb62'
            '2593618feeabf2471130cc58d4951c30d8c6251733407d4be25dadb21cd208c4')

prepare() {
    _patch_ "wlroots-$pkgver"
}

build() {
    ewe-meson "wlroots-$pkgver" build \
        -Ddefault_library=shared \
        -Dbackends=drm,libinput \
        -Drenderers=gles2 \
        -Dexamples=false \
        -Dxwayland=disabled \
        -Dxcb-errors=disabled
    ninja -C build
}

package_wlroots0.20-devel() {
    depends=("wlroots0.20=$pkgver")
    pkgdesc='Modular Wayland compositor library (development package)'

    DESTDIR="$pkgdir" ninja -C build install
    cd "$pkgdir"
    _pick_ libs usr/lib/libwlroots-0.20.so

    _install_license_ "$srcdir/wlroots-$pkgver/LICENSE"
}

package_wlroots0.20() {
    provides=('libwlroots-0.20.so')
    pkgdesc='Modular Wayland compositor library'
    depends=('libdrm' 'libinput' 'seatd' 'libudev-zero' 'libxkbcommon' 'libgles' 'mesa'
             'libegl' 'pixman' 'wayland' 'libdisplay-info' 'lcms2' 'libliftoff')

    mv "$srcdir"/pkgs/libs/* "$pkgdir"
    _install_license_ "wlroots-$pkgver/LICENSE"
}
