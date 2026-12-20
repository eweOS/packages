# Maintainer : schuay <jakob.gruber@gmail.com>
# Contributor : kevin <kevin@archlinux.org>
# Contributor : Christian Schmidt <mucknert@gmx.net>
# Contributor : Markus Meissner <markus@meissna.de>
# Contributor : Nick Erdmann <erdmann@date.upb.de>

pkgname=nethack
pkgver=5.0.0
pkgrel=1
pkgdesc='A single player dungeon exploration game'
arch=(x86_64 aarch64 riscv64 loongarch64)
url="https://www.nethack.org/index.html"
license=('NGPL')
depends=('ncurses' 'lua54')
makedepends=('linux-headers')
# 0001: Downstream, build against eweOS lua54 instead of the empty Git submodule
source=(
  "https://www.nethack.org/download/${pkgver}/${pkgname}-${pkgver//./}-src.tgz"
  "0001-use-system-lua54.patch"
  "${pkgname}.sysusers"
  "${pkgname}.tmpfiles"
)
sha512sums=('a668525d9030055a4b7a504ff6a6b028d4a6d6db5b79a1f1e716d60d40346c0e6d4ac281f393a6ae8aa0453103850bafc67882a75f0518fecc6225af5efda1db'
            'dc65a58bb2c2c276791e22f7318f641614b43179e1204a21e70db9cb1ecaaea7281e143a22e7fe392497e85ad7e0e712869b16170d78a24775a9b0fb5fe3d0b4'
            '1d25aa38b6c31c5f23fbdf07cd4f473bc5f624d45b924218becaca7ccecad3afe91dd77717cfefeaf0fb183cae71b6a14a25d4cd97a560145d5d89a90f1b70bb'
            'eb3cc732e940469850e4bfe84fc2be0e291f5597db5cd04ee48b7ba7e9eb44a61ea15fc139445ab5db0decd291a2e51a2a0727362a93018dfce67c0c113a4732')
_builddir="NetHack-${pkgver}"

prepare()
{
  _patch_ "$_builddir"

  cd "$_builddir"

  # we are setting up for setgid games, so modify all necessary permissions
  # to allow full access for groups

  sed -e '/^HACKDIR/ s|/games/lib/nethackdir|/var/games/nethack/|' \
    -e '/^SHELLDIR/ s|/games|/usr/bin|' \
    -e '/^VARDIRPERM/ s|0755|0775|' \
    -e '/^VARFILEPERM/ s|0600|0664|' \
    -e '/^GAMEPERM/ s|0755|02755|' \
    -e 's|\(DSYSCF_FILE=\)\\"[^"]*\\"|\1\\"/var/games/nethack/sysconf\\"|' \
    -e 's|\(DHACKDIR=\)\\"[^"]*\\"|\1\\"/var/games/nethack/\\"|' \
    -i sys/unix/hints/linux.500

  sed -e 's|^#GAMEUID.*|GAMEUID = root|' \
    -e 's|^#GAMEGRP.*|GAMEGRP = games|' \
    -e '/^FILEPERM\s*=/ s|0644|0664|' \
    -e '/^DIRPERM\s*=/ s|0755|0775|' -i sys/unix/Makefile.top
}

build()
{
  cd "$_builddir/sys/unix"
  sh setup.sh hints/linux.500

  cd "$srcdir/$_builddir"
  make musl=1 WANT_WIN_TTY=1 WANT_WIN_CURSES=1 \
    CCFLAGS="$CFLAGS $CPPFLAGS -DNHL_VERSION_EXPECTED=LUA_VERSION_RELEASE_NUM" \
    LFLAGS="$LDFLAGS -lm"
}

package()
{
  cd "$_builddir"

  install -dm755 "$pkgdir"/usr/share/{man/man6,doc/nethack}
  install -dm775 "$pkgdir"/var/games/
  make musl=1 WANT_WIN_TTY=1 WANT_WIN_CURSES=1 \
    PREFIX="$pkgdir" MANDIR="$pkgdir/usr/share/man/man6" -j1 install manpages
  sed -e "s|HACKDIR=$pkgdir/|HACKDIR=/|" \
    -e 's|HACK=$HACKDIR|HACK=/usr/lib/nethack|' \
    -i "$pkgdir"/usr/bin/nethack

  install -dm755 "$pkgdir"/usr/lib/nethack
  mv "$pkgdir"/var/games/nethack/{nethack,recover} "$pkgdir"/usr/lib/nethack/

  _install_sysusers_ "$srcdir/${pkgname}.sysusers"
  _install_tmpfiles_ "$srcdir/${pkgname}.tmpfiles"

  install -Dm644 doc/Guidebook.txt "$pkgdir"/usr/share/doc/nethack/Guidebook.txt
  install -Dm644 dat/license "$pkgdir"/usr/share/licenses/$pkgname/LICENSE
}
