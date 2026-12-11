# homebrew-tap

My personal Homebrew tap.

```sh
brew tap k-dang/tap
brew trust k-dang/tap
brew install --cask snip-snip
```

## Releasing a new version

Edit the cask or formula, set `version`, and update `sha256`:

```sh
shasum -a 256 <downloaded-asset>
```

GUI apps go in `Casks/`, command-line tools in `Formula/`.
