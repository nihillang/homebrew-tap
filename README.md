# Homebrew tap of Nihil

```sh
brew install nihillang/tap/nihil
```

[Nihil](https://nihil-lang.dev) is a programming language with no keywords, compiled straight to
native code. The formula installs the release packages of
[nihillang/nihil](https://github.com/nihillang/nihil/releases): macOS on Apple silicon (compiling
needs the Xcode Command Line Tools, `xcode-select --install`) and Linux on x86_64.

After each release, the formula is written again with `dist/brew-formula.sh VERSION` from the
nihil repository.
