# Maintainer: Yao Zi <ziyao@disroot.org>

pkgname=kicad-library
pkgver=10.0.9
pkgrel=1
pkgdesc='Symbol, footprint and template library for KiCAD'
url='https://gitlab.com/kicad/libraries'
arch=(x86_64 aarch64 riscv64 loongarch64)
license=("CC-BY-SA-4.0 WITH KiCad-libraries-exception")
makedepends=(cmake python)
source=("https://gitlab.com/kicad/libraries/kicad-symbols/-/archive/$pkgver/kicad-symbols-$pkgver.tar.gz"
	"https://gitlab.com/kicad/libraries/kicad-footprints/-/archive/$pkgver/kicad-footprints-$pkgver.tar.gz"
	"https://gitlab.com/kicad/libraries/kicad-templates/-/archive/$pkgver/kicad-templates-$pkgver.tar.gz")
options=(!strip) # This contains data only.
sha256sums=('a3388fa53de46218ef30f793f03fa06f459b5e474999d4dcb534c70ca23b23c4'
            '5ac3610ab9474c6409e63a2c235fcc7028c104213c0b77a74315497c96775635'
            'f10dc0ad30071491b9459f0868ec5a628a410489c29f991823d8c63d4a3874ff')

build() {
	for d in symbols footprints templates; do
		cmake -S "kicad-$d-$pkgver" -B "$d-build"	\
			-DCMAKE_INSTALL_PREFIX=/usr
		cmake --build "$d-build"
	done
}

package() {
	for d in symbols footprints templates; do
		DESTDIR="$pkgdir" cmake --install "$d-build"
		_install_license_ "kicad-$d-$pkgver/LICENSE.md" "$d"
	done
}
