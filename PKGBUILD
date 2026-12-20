# Maintainer: Yukari Chiba <i@0x7f.cc>
# Contributor: Aleksana QwQ <me@aleksana.moe>
# Contributor: Eric Long <i@hack3r.moe>

pkgbase=pacman
pkgname=(libalpm pacman repo-tools)
pkgver=7.1.0
pkgrel=6
arch=(x86_64 aarch64 riscv64 loongarch64)
url=https://www.archlinux.org/pacman/
license=(GPL-2.0-or-later)
makedepends=(meson libarchive openssl ninja acl curl xz gpgme)  # TODO: asciidoc doxygen
checkdepends=(python)
# 0001: new feature, to be upstreamed
# 0002: Under review, fix pacman hang/crash in child process with cURL 8.20
#       which carries a lot improvements in multi-threading.
#       https://gitlab.archlinux.org/pacman/pacman/-/merge_requests/361
#
#       Related reports: https://gitlab.archlinux.org/pacman/pacman/-/work_items/319
source=(https://gitlab.archlinux.org/pacman/pacman/-/archive/v$pkgver/pacman-v$pkgver.tar.gz
        0001-rust-ltoflags.patch
        0002-libalpm-invalidate-curl-data-in-child.patch
        pacman.conf
        makepkg.conf
        function_patch.sh
        function_dinit.sh
        function_pick.sh
        function_sysutils.sh
        function_license.sh
        script_warndirs.sh
        script_noglibc.sh)
sha256sums=('1090f680958a73dc1f443a1eb919bd2ad77b3caff38e92e9737dec100c647bc9'
            'de0902f0e3a4607bfcbac2df8ab0707f63f0b39ea3f0ec7c306f2af1fff447b5'
            '5865513b59a2b7937f581f66de3163a78b55d6d631489b7bfe6e3ad2953486c6'
            '0865036ef04a06b00926640ac7db2275988b834f435101e8110eedf8a2e58b88'
            'a2c787c7e56d6ae79259e7d99433ee50bde6a6afbc2dafcb8c2c9584ba1d660c'
            '738432ead6dae6c63a5cbd33e110f8a5e34f5143d125e183cf77dc3dbe87fe92'
            '5333ff411cc43ad8073c4c0b553426c5e44e359bf0b5fef5434f2378bc8210a7'
            '7d2ad28bef8f9f77f33929d2050244a6f29941de6ad0793b6820caee3dbd84e3'
            '5648db8988c73588c05eccaa4329f6d3bd95ec1e39f2337eb1f21641ee73d479'
            '35bcd3281043a7f4cc6ac7ee4b8978c0a90b3a14961139fdf24622100107af98'
            'd27c97f70514de91e054b8e9141436d2e0180af69844dda7bef48014503d531a'
            '403a7a06966faad2ec06ff6aedf553728d24714dc8f16183afa227b3bd9dbe4a')

FLIST_LIBALPM=(
  'usr/include/*'
  'usr/lib/*'
  'usr/share/locale/*/LC_MESSAGES/libalpm.mo'
  'usr/share/man/man3/libalpm*'
  'usr/share/man/man5/alpm*'
  'usr/share/libalpm/hooks'
)

FLIST_PACMAN=(
  'usr/bin/pacman*'
  'usr/bin/testpkg'
  'usr/bin/vercmp'
  'usr/share/bash-completion/completions/pacman*'
  'usr/share/locale/*/LC_MESSAGES/pacman*.mo'
  'usr/share/man/man*/pacman*'
  'usr/share/man/man8/vercmp.8.gz'
  'usr/share/zsh/site-functions/_pacman'
  'var/cache/pacman/pkg/'
  'var/lib/pacman/'
  'usr/bin/makepkg*'
  'usr/share/bash-completion/completions/makepkg*'
  'usr/share/makepkg-template/'
  'usr/share/makepkg'
  'usr/share/man/man*/makepkg*'
  'usr/share/man/man5/BUILDINFO.5.gz'
  'usr/share/man/man5/PKGBUILD.5.gz'
  'usr/share/pacman/*'
  'usr/share/pkgconfig/*'
)

FLIST_REPO_TOOLS=(
  'usr/bin/repo*'
  'usr/share/man/man*/repo-*'
)

prepare(){
  _patch_ "$pkgbase-v$pkgver"
}

build() {
  makepkg_cflags="-Os -pipe"
  # Note: riscv64 and loongarch64 don't support -fno-plt.
  case $CARCH in
    x86_64) makepkg_cflags+=" -fno-plt -march=x86-64 -fstack-clash-protection -fcf-protection" ;;
    aarch64) makepkg_cflags+=" -fno-plt -march=armv8-a" ;;
    riscv64) makepkg_cflags+=" -march=rv64gc" ;;
    loongarch64) makepkg_cflags+=" -march=la64v1.0 -mcmodel=medium" ;;
  esac
  case $CARCH in
    riscv64) makepkg_rustarch="riscv64gc" ;;
    *) makepkg_rustarch="${CARCH}"
  esac
  case $CARCH in
    riscv64|loongarch64) makepkg_lto="!lto" ;;
    *) makepkg_lto="lto"
  esac
  sed -i ./makepkg.conf \
    -e "s|@@BUILD_GEN_CFLAGS@@|$makepkg_cflags|g" \
    -e "s|@@BUILD_GEN_RUSTARCH@@|$makepkg_rustarch|g" \
    -e "s|@@BUILD_GEN_LTO@@|$makepkg_lto|g"

  cd "$pkgbase-v$pkgver"
  sed -i -e 's/EUID == 0/EUID == -1/' scripts/makepkg.sh.in
  sed -i '/bsdtar -xf .*dbfile/s|-C|--no-fflags -C|' scripts/repo-add.sh.in

  ewe-meson \
    -Dscriptlet-shell=/usr/bin/bash \
    -Dldconfig=/usr/bin/ldconfig \
    -Ddoc=disabled \
    build
  # TODO: -Ddoc=enabled -Ddoxygen=enabled
  meson compile -C build

  DESTDIR="$srcdir/PKGDIR" meson install -C build
  cd "$srcdir/PKGDIR"
  _pick_ libalpm ${FLIST_LIBALPM[@]}
  _pick_ pacman ${FLIST_PACMAN[@]}
  _pick_ repo-tools ${FLIST_REPO_TOOLS[@]}
}

package_libalpm() {
  pkgdesc="Arch Linux package management library"
  depends=(libarchive curl gettext gpgme openssl)
  provides=(libalpm.so)

  mv "$srcdir"/pkgs/libalpm/* "$pkgdir"
}

package_pacman() {
  pkgdesc="A library-based package manager with dependency support"
  depends=(bash "libalpm=$pkgver" fakeroot pacman-mirrorlist)
  provides+=(makepkg)
  backup=(etc/pacman.conf etc/makepkg.conf)

  mv "$srcdir"/pkgs/pacman/* "$pkgdir"
  install -Dm644 "$srcdir/pacman.conf" "$pkgdir/etc/pacman.conf"

  install -Dm644 "$srcdir/makepkg.conf" "$pkgdir/etc/makepkg.conf"
  install -Dm644 "$srcdir/function_patch.sh" "$pkgdir/usr/share/makepkg/function_patch.sh"
  install -Dm644 "$srcdir/function_pick.sh" "$pkgdir/usr/share/makepkg/function_pick.sh"
  install -Dm644 "$srcdir/function_dinit.sh" "$pkgdir/usr/share/makepkg/function_dinit.sh"
  install -Dm644 "$srcdir/function_sysutils.sh" "$pkgdir/usr/share/makepkg/function_sysutils.sh"
  install -Dm644 "$srcdir/function_license.sh" "$pkgdir/usr/share/makepkg/function_license.sh"
  install -Dm644 "$srcdir/script_warndirs.sh" "$pkgdir/usr/share/makepkg/lint_package/warndirs.sh"
  install -Dm644 "$srcdir/script_noglibc.sh" "$pkgdir/usr/share/makepkg/lint_package/noglibc.sh"

  # TODO: poor performance
  sed -i 's/lint_package_functions/#lint_package_functions/' $pkgdir/usr/share/makepkg/lint_package/build_references.sh
}

package_repo-tools() {
  pkgdesc="Package database maintenance utilities for pacman"
  arch=(any)
  depends=(pacman)

  mv "$srcdir"/pkgs/repo-tools/* "$pkgdir"
}
