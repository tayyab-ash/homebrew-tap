# Homebrew tap

Mac apps by [Tayyab](https://www.tayyabx.com), for [Homebrew](https://brew.sh).

## SwapFold

[SwapFold](https://swapfold.tayyabx.com) copies files between an Android phone and a Mac over USB.
It needs macOS 14 or later and isn't notarized by Apple.

    brew install --cask tayyab-ash/tap/swapfold

To update it:

    brew update && brew upgrade --cask swapfold

To remove it, without or with its settings:

    brew uninstall --cask swapfold
    brew uninstall --zap --cask swapfold

## A new version

Once `SwapFold-<version>.pkg` is on the website, change `version` and `sha256` in `Casks/swapfold.rb`:

    shasum -a 256 SwapFold-<version>.pkg
