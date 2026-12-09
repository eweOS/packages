# Maintainer: Yao Zi <ziyao@disroot.org>

pkgbase=wxwidgets
pkgname=(wxwidgets-gtk3)	# TODO: package the QT variant
pkgver=3.2.12
pkgrel=2
pkgdesc='Cross-Platform C++ GUI Library'
url='Cross-Platform'
arch=(x86_64 aarch64 riscv64 loongarch64)
license=(LGPL-2.0-or-later WITH WxWindows-exception-3.1)
depends=(musl gtk3 libjpeg libpng libtiff libwebp zlib-ng expat libsecret
	 sdl2 libnotify gstreamer pcre2 nanosvg webkit2gtk-4.1)
makedepends=(gstreamer-devel gst-plugins-bad cmake samurai)
# 0001: Taken from Alpine Linux, define macro wrappers to provide _l variants
#	for string functions.
#	https://git.alpinelinux.org/aports/diff/community/wxwidgets/musl-locale-l.patch?id=cc5b7b05c04630cc1cb3f396604630c98d3b3141
source=("https://github.com/wxWidgets/wxWidgets/releases/download/v$pkgver/wxWidgets-$pkgver.tar.bz2"
	0001-Adapt-musl-locale-l.patch)
sha256sums=('a62719bb5e1dcc41c1a6fc1eecd499c7ee8521f70402c7b1bb3342a1e16344e0'
            '69f2dc1a98fbddf338e301f5d45fdd0a84d3692ec48a83b8f29c39b9ecee9d82')
_srcdir="wxWidgets-$pkgver"

prepare() {
	_patch_ "$_srcdir"
}

build() {
	# CMake 4.5's GLU target links OpenGL::GL, absent on EGL-only systems.
	# TODO: Enable Webview
	#	Enable spellcheck (require gspell)
	cmake -S "$_srcdir" -B build -G Ninja \
		-DCMAKE_BUILD_TYPE=Release	\
		-DCMAKE_INSTALL_PREFIX=/usr	\
		-DOPENGL_USE_GLX=OFF		\
		-DOPENGL_USE_EGL=ON		\
		-DOPENGL_USE_GLES2=ON		\
		-DOPENGL_USE_GLES3=ON		\
		-DOPENGL_USE_OPENGL=ON		\
		-DwxUSE_SYS_LIBS=ON		\
		-DwxUSE_SPELLCHECK=OFF		\
		-DwxUSE_NANOSVG="sys"		\
		-DOPENGL_glu_LIBRARY=FALSE
	cmake --build build
}

package_wxwidgets-gtk3() {
	DESTDIR="$pkgdir" cmake --install build
	_install_license_ "$_srcdir"/docs/licence.txt

	# CMake's symlink helper embeds DESTDIR in the link target.
	ln -sfn "../lib/wx/config/gtk3-unicode-${pkgver%.*}" "$pkgdir/usr/bin/wx-config"
	ln -sfn "wxrc-${pkgver%.*}" "$pkgdir/usr/bin/wxrc"
}
