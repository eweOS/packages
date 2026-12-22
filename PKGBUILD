# Maintainer: Yukari Chiba <i@0x7f.cc>

pkgname=dbus
pkgver=1.16.6
pkgrel=3
pkgdesc="Freedesktop.org message bus system"
url="https://wiki.freedesktop.org/www/Software/dbus/"
arch=(x86_64 aarch64 riscv64 loongarch64)
license=(GPL-2.0-or-later custom)
depends=(musl expat glib)
makedepends=(python linux-headers meson ninja libxslt docbook-xsl)
source=(
  "https://gitlab.freedesktop.org/dbus/${pkgname}/-/archive/${pkgname}-${pkgver}/dbus-${pkgname}-${pkgver}.tar.gz"
  dbus.service
  dbus.user.service
  dbus-system-session
  dbus-user-session
  dbus.tmpfiles
  dbus.sysusers
)
provides=(
  libdbus
  libdbus-1.so
)
sha256sums=('823963ad1c6ba0b43e1c239aa2c9d548048a0dc03f9baeb166ecbe1cdf84f7b3'
            '5d134f6d22600337e0b577c53213d6dc9dddd83de8dcd17f8c56f632f76ed654'
            '89637ed2fef64e5f0fd67f297828242ec0d24e70468fd308c3c475f219bc815d'
            'da9ac8ffa3d3e063bce04332b58215e3741f4be4040307d0317a3ba775d3d68a'
            'ea47f0e560b61a089a4b2eadd1bb27983694ee0ef9e5f1417658a2d56f1bd620'
            '3879befd9634c016a66271e39f00233638e3bcccd9f48f43e3589c79638b16c6'
            'fd03ccef383b40c60fa538481c276ea113709a161cc340c6db00adf99d9e7993')

build()
{
  ewe-meson "dbus-$pkgname-$pkgver" build \
    --libexecdir=/usr/lib/dbus-1.0 \
    --localstatedir=/var \
    -Druntime_dir=/run \
    -Ddbus_user=dbus \
    -Dsystem_pid_file=/run/dbus/pid \
    -Dsystem_socket=/run/dbus/system_bus_socket \
    -Dinotify=enabled \
    -Duser_session=true \
    -Dx11_autolaunch=disabled \
    -Ddoxygen_docs=disabled \
    -Dducktype_docs=disabled \
    -Dqt_help=disabled \
    -Dselinux=disabled \
    -Dapparmor=disabled \
    -Dkqueue=disabled \
    -Dlaunchd=disabled \
    -Dlibaudit=disabled \
    -Dsystemd=disabled

  meson compile -C build
}

check () {
  local timeout_multiplier=1
  if [[ $CARCH == riscv64 ]]; then
    # test-refs exceeds its 60-second internal timeout on riscv64.
    timeout_multiplier=5
    export DBUS_TEST_TIMEOUT_MULTIPLIER="$timeout_multiplier"
  fi
  meson test -C build --timeout-multiplier "$timeout_multiplier"
}

package()
{
  meson install -C build --destdir="$pkgdir"

  rm -r "$pkgdir"/{etc,var}

  _dinit_install_services_ "$srcdir"/dbus.service
  _dinit_install_user_services_ "$srcdir"/dbus.user.service
  _dinit_enable_user_services_ dbus
  _dinit_install_helpers_ "$srcdir"/dbus-system-session
  _dinit_install_user_helpers_ "$srcdir"/dbus-user-session
  _install_sysusers_ "$srcdir"/dbus.sysusers
  _install_tmpfiles_ "$srcdir"/dbus.tmpfiles
  _install_license_ "$srcdir/dbus-$pkgname-$pkgver/COPYING"

  chmod 4750 "$pkgdir/usr/lib/dbus-1.0/dbus-daemon-launch-helper"
}
