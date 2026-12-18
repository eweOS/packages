# Maintainer: Yao Zi <ziyao@disroot.org>

pkgname=repo
pkgver=2.75
pkgrel=1
pkgdesc='A tool built on top of Git to manage many repositories'
url='https://android.googlesource.com/tools/repo'
arch=(any)
license=(Apache-2.0)
depends=(python git)
source=("git+https://android.googlesource.com/tools/repo#tag=v$pkgver")
sha256sums=('3007b0072ed63492999653cb4844c812ae7205266c624d6fc783e598bae6ae7f')

package() {
	cd "$pkgname"
	install -Dm755 repo "$pkgdir"/usr/bin/repo
	_install_license_ LICENSE
}
