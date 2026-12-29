# Maintainer: Weird Gumi <weirdgumi@tutamail.com>

_name=TypeScript
pkgname=typescript
pkgver=7.1.2
pkgrel=2
pkgdesc='JavaScript with syntax for types'
arch=(x86_64 aarch64 riscv64 loongarch64)
url=https://www.typescriptlang.org
license=(Apache-2.0)
depends=(musl nodejs)
makedepends=(npm go)
source=($pkgname-$pkgver.tar.gz::https://github.com/microsoft/$_name/archive/refs/tags/v$pkgver.tar.gz)
sha256sums=(d6b2903e9ba50144a3d5580bdc9d59e80f0a0534574f4afee94088574b727fca)

prepare() {
  cd $_name-$pkgver
  npm ci --ignore-scripts
  go -C tools mod download
  go -C tsc mod download
}

build() {
  cd $_name-$pkgver
  export CGO_ENABLED=1
  npx hereby typescript:build-main --no-generate --respectGoEnv
  npx hereby typescript:build-platform --no-generate --platform wasip1-wasm
  npx hereby typescript:build-platform --no-generate --respectGoEnv --platform linux-$(node -p process.arch)
}

check() {
  cd $_name-$pkgver
  npx hereby typescript:test-package --no-generate --forRelease
}

package() {
  cd $_name-$pkgver/built/npm
  local node_modules=$(npm root -g)
  install -d "$pkgdir"$node_modules/@$pkgname
  cp -a $pkgname "$pkgdir"$node_modules
  cp -a $pkgname-linux-$(node -p process.arch) "$pkgdir"$node_modules/@$pkgname

  cd "$pkgdir"/usr
  install -d bin share/{doc/$pkgname,licenses/$pkgname}
  ln -s $node_modules/$pkgname/bin/tsc bin
  ln -s $node_modules/$pkgname/README.md share/doc/$pkgname
  ln -s $node_modules/$pkgname/LICENSE share/licenses/$pkgname
  ln -s $node_modules/$pkgname/NOTICE.txt share/licenses/$pkgname/NOTICE
}
