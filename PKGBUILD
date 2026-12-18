# Maintainer: Yukari Chiba <i@0x7f.cc>

pkgbase=mtr
pkgname=(mtr mtr-gtk)
pkgver=0.97
pkgrel=1
pkgdesc='Combines the functionality of traceroute and ping into one tool'
url='https://www.bitwizard.nl/mtr/'
arch=(x86_64 aarch64 riscv64 loongarch64)
license=('GPL-2.0-only')
depends=('musl' 'jansson' 'ncurses' 'libcap')
makedepends=('gtk3' 'linux-headers')
source=(
  https://github.com/traviscross/mtr/archive/v${pkgver}/${pkgbase}-${pkgver}.tar.gz
  mtr.install
)
sha256sums=('ac613e53c982300f3c6c1111be0e07e27271a7fec8a15d37f1c32a7a8c365d75'
            '881705988d847a51d80464ba8575420da19a97c8272e7d59349c40e623f25e65')
install=mtr.install

prepare()
{
  cp -r ${pkgbase}-${pkgver} ${pkgbase}-gtk-${pkgver}
  for variant in "${pkgname[@]}"; do
    pushd ${variant}-${pkgver}
    autoreconf -fiv
    popd
  done
}

build()
{
  # musl does not define _XOPEN_SOURCE from _GNU_SOURCE; ncursesw needs it for addwstr.
  export CPPFLAGS="${CPPFLAGS:+$CPPFLAGS }-D_XOPEN_SOURCE=700"

  for variant in "${pkgname[@]}"; do
    if [ "$variant" == "mtr-gtk" ]; then
      without_gtk3="--with-gtk"
    else
      without_gtk3="--without-gtk"
    fi
    pushd ${variant}-${pkgver}
    ./configure \
      --prefix=/usr \
      --sbindir=/usr/bin \
      ${without_gtk3}
    make
    popd
  done
}

package_mtr()
{
  cd ${pkgname}-${pkgver}
  make DESTDIR="${pkgdir}" install
}

package_mtr-gtk()
{
  depends+=(gtk3)
  provides=(mtr)
  conflicts=(mtr)

  cd ${pkgname}-${pkgver}
  make DESTDIR="${pkgdir}" install
}
