# Maintainer: Yukari Chiba <i@0x7f.cc>

pkgname=typst
pkgver=0.15.1
pkgrel=2
pkgdesc='A markup-based typesetting system for the sciences'
arch=(x86_64 aarch64 riscv64 loongarch64)
url="https://$pkgname.app"
_url="https://github.com/$pkgname/$pkgname"
license=(Apache-2.0)
depends=(openssl)
makedepends=(cargo
             git)
optdepends=('otf-libertinus: additional weights and variants for default font'
            'ttf-linux-libertine: legacy default font prior to v0.12.0')
_archive="$pkgname-$pkgver"
# 0001: Downstream, skip tests with non-reproducible SVG/PDF hashes under musl
# 0002: Backport, compare file modules by file id on riscv64
# https://github.com/typst/typst/commit/f0a1b836d9de18a6f19c253544c1975bafa6089e
# 0003: Backport, add generic Q0.15 LUT4-to-3 transforms for non-SIMD targets
# https://github.com/awxkee/moxcms/commit/77e494e73871c0f323bc5b15423f8f667577ab86
source=("$_url/archive/v$pkgver/$_archive.tar.gz"
        "0001-skip-nonreproducible-hash-tests.patch"
        "0002-compare-file-modules-by-file-id.patch"
        "0003-add-generic-q0-15-lut4-to-3-transforms.patch")
sha256sums=('c07909e01a2a6941e52c9b616e48c209c755eed416d62bcf5583c37a4aca01a3'
            '7443ae971d499ba24e2b88ba737fb7b9ea2acb89a17247576bd405775d876432'
            '21e7b1a24dcc5eaa60c3b244dbb7d3241c7b15cee764a81b040438cd175abbfd'
            'ee9d9e9eef64e3fe19ca81dc57d9e435934d785f3e968aa83b22b0e68d50eb80')

prepare() {
	cd "$_archive"
	patch -Np1 -i "$srcdir/0001-skip-nonreproducible-hash-tests.patch"
	patch -Np1 -i "$srcdir/0002-compare-file-modules-by-file-id.patch"
	cargo fetch --locked --target "$RUSTHOST"
	local _moxcms
	_moxcms=$(find "${CARGO_HOME:-$HOME/.cargo}"/registry/src \
		-path '*/moxcms-0.8.1/src/conversions/transform_lut4_to_3.rs' -print -quit)
	[[ -n "$_moxcms" ]]
	# Cargo's extracted registry cache persists across builds.
	if ! grep -q 'TransformLut4To3Q0_15' "$_moxcms"; then
		patch -d "${_moxcms%/src/conversions/transform_lut4_to_3.rs}" -Np1 \
			-i "$srcdir/0003-add-generic-q0-15-lut4-to-3-transforms.patch"
	fi
}

build() {
	local hash=$(gunzip < "$_archive.tar.gz" | git get-tar-commit-id)
	cd "$_archive"
	CFLAGS+=' -ffat-lto-objects'
	export TYPST_VERSION="$pkgver"
	export TYPST_COMMIT_SHA="${hash::8}"
	export GEN_ARTIFACTS=artifacts/
	export OPENSSL_NO_VENDOR=true
	cargo build -p typst-cli --frozen --release
}

check() {
	cd "$_archive"
	cargo test --workspace --frozen
}

package() {
	cd "$_archive"
	local _artifacts='crates/typst-cli/artifacts'
	install -Dm0755 -t "$pkgdir/usr/bin/" "target/release/$pkgname"
	install -Dm0644 -t "$pkgdir/usr/share/man/man1/" "$_artifacts/$pkgname"*.1
	install -Dm0644 -t "$pkgdir/usr/share/zsh/site-functions/" "$_artifacts/_$pkgname"
	install -Dm0644 -t "$pkgdir/usr/share/fish/vendor_completions.d/" "$_artifacts/$pkgname.fish"
	install -Dm0644 "$_artifacts/$pkgname.bash" "$pkgdir/usr/share/bash-completion/completions/$pkgname"
}
