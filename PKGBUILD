# Maintainer: Yao Zi <ziyao@disroot.org>

pkgname=mutt
pkgver=2.5.0
pkgrel=1
pkgdesc='The Mutt E-mail Client.'
url='http://www.mutt.org/'
arch=(x86_64 aarch64 riscv64 loongarch64)
license=(GPL-2.0-or-later)
depends=(ncurses sqlite zlib-ng openssl libsasl gdbm libidn2 gpgme
	 libgpg-error)
optdepends=('perl: for smime_keys'
            'python: for mutt_oauth2.py and markdown2html')
source=("http://ftp.mutt.org/pub/mutt/mutt-$pkgver.tar.gz")
sha256sums=('79f6570357a8b9c85360e60c7729e7df271916781a4f3eb53b01b644dc4faa09')

build () {
	cd mutt-$pkgver

	local features=(
		--disable-largefile
		--enable-autocrypt
		--enable-gpgme
		--enable-pgp
		--enable-smime
		--enable-sidebar
		--enable-compressed
		--disable-dotlock
		--enable-pop
		--enable-imap
		--enable-smtp
		--disable-debug
		--enable-flock
		--enable-fcntl
		--enable-filemonitor
		--enable-warnings
		--enable-nfs-fix
		--enable-mailtool
		--disable-locale-fix
		--enable-exact-address
		--enable-hcache
	)

	local libs=(
		--with-sqlite3
		--without-mixmaster
		--with-ncurses
		--without-bundle-regex
		--without-gss
		--with-zlib
		--with-ssl
		--without-gnutls
		--with-sasl
		--without-gsasl
		--without-tokyocabinet
		--with-gdbm
		--without-idn
		--with-idn2
	)

	./configure --prefix=/usr \
		${features[*]}				\
		${libs[*]}				\
		--sysconfdir=/etc			\
		--with-mailpath=/var/spool/mail

	make
}

# No real testsuite included, the "check" target checks TABs and possible code
# security problems, and running shellcheck on a script. It seems for
# development purpose only.

package() {
	cd mutt-$pkgver

	make install DESTDIR=$pkgdir
	rm $pkgdir/etc/*.dist
}
