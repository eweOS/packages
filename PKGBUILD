# Maintainer: Yukari Chiba <i@0x7f.cc>

pkgname=python-pytz
pkgver=2026.6
pkgrel=1
arch=('any')
url="https://pypi.python.org/pypi/pytz"
license=("MIT")
pkgdesc="Cross platform time zone library for Python"
depends=('python' 'tzdata')
makedepends=('python' 'python-setuptools')
source=("https://pypi.io/packages/source/p/pytz/pytz-${pkgver}.tar.gz"
        "0001-Use-the-system-zoneinfo-from-the-tzdata-package.patch")
sha512sums=('44e6453347143661842b605a3a02a08d007d40c1f749406d973ff919927c267de20bad69acfe558aa795f7e26eee628423533204f320b570cc535acfe32e6df5'
            '31df3082fb0ac1a17b26b190bf04ff95247ba253b69fe1be7a298fa2fe88d75a530d5aa61450696df05b0416f7371cae90fb0b283c31cc3ee18d361f0cbe5374')

prepare() {
    cd pytz-$pkgver
    patch -p2 -i ../0001-Use-the-system-zoneinfo-from-the-tzdata-package.patch

    rm -r pytz/zoneinfo/
}

build(){
    cd pytz-$pkgver
    python setup.py build
}

check(){
    cd pytz-$pkgver/pytz/tests
    python3 test_tzinfo.py
}

package(){
    cd pytz-$pkgver
    python3 setup.py install --root="$pkgdir"/

    install -Dm644 LICENSE.txt "$pkgdir"/usr/share/licenses/$pkgname/LICENSE
}
