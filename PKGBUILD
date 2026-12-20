# Maintainer: Yao Zi <me@ziyao.cc>

pkgname=lact
pkgver=0.10.1
pkgrel=1
pkgdesc='Linux GPU configuration and monitoring tool'
url='https://github.com/ilya-zlobintsev/LACT'
arch=(x86_64 aarch64 riscv64 loongarch64)
license=(MIT)
depends=(musl llvm-libs libadwaita cairo glib graphene gtk4 pango libdisplay-info hwdata)
makedepends=(rust linux-uapi-headers)
checkdepends=(fuse)
# 0001: Downstream, mention dinit instead of systemd in the service setup
#	and daemon connection help text.
# 0002: Backport, use the libdisplay-info fork supporting 0.4
#	https://github.com/ilya-zlobintsev/LACT/commit/984a7043538fea1b017ffa2a7767f1e4790d7e37
source=("$pkgname-$pkgver.tar.gz::https://github.com/ilya-zlobintsev/LACT/archive/refs/tags/v$pkgver.tar.gz"
	lactd.service
	0001-Dinitize-help-text.patch
	0002-Use-libdisplay-info-0.4-compatible-binding.patch)
sha256sums=('cbbbd0336fb65ce539ea29d99fe2e38f7c82de08c07d26dfab355735a88d853c'
            '84548b2cbea5316e6661fdfbea0e501362ffa26c378ec0d23223c3064c99853d'
            '864c1654015a2b6bfc033f656bb40b01f9c4af32a30a075e32503d756f93f91e'
            'a603544923b60f20ea5a4faca98199d71907344e6828681b77d44fb19f4e7d9d')

prepare() {
	_patch_ "LACT-$pkgver"

	cd "LACT-$pkgver"
	cargo fetch --locked --target "$RUSTHOST"
}

build() {
	cd "LACT-$pkgver"
	cargo build --frozen --release --all-features
}

check() {
	cd "LACT-$pkgver"
	local test_args=()
	# tests::apply_settings mounts a FUSE mock sysfs and fails with ENOENT without /dev/fuse.
	if [ ! -c /dev/fuse ]; then
		test_args+=(--skip tests::apply_settings)
	fi
	cargo test --frozen --release --all-features -- "${test_args[@]}"
}

package() {
	_dinit_install_services_ lactd.service

	cd "LACT-$pkgver"
	install -Dm755 "target/release/$pkgname" "$pkgdir/usr/bin/$pkgname"
	_install_license_ LICENSE
}
