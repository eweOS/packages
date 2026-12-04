change-id = 162423
profile = "user"

[llvm]
link-shared = true
static-libstdcpp = false
use-libcxx = true

[build]
build = "%RUSTTARGET%"
target = ["%RUSTTARGET%"]
cargo = "/usr/bin/cargo"
rustc = "/usr/bin/rustc"
rustfmt = "/usr/bin/rustfmt"
locked-deps = true
vendor = true
tools = [
  "cargo",
  "clippy",
  "rustfmt",
  "rustdoc",
  "analysis",
  "rust-demangler",
  "rust-analyzer-proc-macro-srv",
  "rust-src",
]
sanitizers = false
profiler = true
# Generating docs fails with the wasm32-* targets
docs = false
optimized-compiler-builtins = "%COMPILERRTPATH%"
allocator = "system"

[install]
prefix = "/usr"

[rust]
debuginfo-level-std = 2
channel = "stable"
rpath = false
backtrace-on-ice = true
remap-debuginfo = true
musl-root = "/usr"
llvm-libunwind = "system"
# LLVM crashes when passing an object through ThinLTO twice.  This is triggered
# when using rust code in cross-language LTO if libstd was built using ThinLTO.
# http://blog.llvm.org/2019/09/closing-gap-cross-language-lto-between.html
# https://github.com/rust-lang/rust/issues/54872
codegen-units-std = 1
# musl target produces warnings
deny-warnings = false
lld = false

[target.%RUSTTARGET%]
crt-static = false
llvm-config = "/usr/bin/llvm-config"

[dist]
compression-formats = ["gz"]
