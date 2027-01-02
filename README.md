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

## Walnut

[Walnut](https://github.com/tayyab-ash/walnut) opens and creates archives such as ZIP, 7z and RAR.
It needs macOS 13 or later and isn't notarized by Apple.

    brew install --cask tayyab-ash/tap/walnut

To update it:

    brew update && brew upgrade --cask walnut

To remove it, without or with its settings:

    brew uninstall --cask walnut
    brew uninstall --zap --cask walnut

## A new version

Once the new installer is online, change `version` and `sha256` in the app's file in `Casks`.
SwapFold's installers are on its website, and Walnut's are on its
[releases page](https://github.com/tayyab-ash/walnut/releases).

    shasum -a 256 SwapFold-<version>.pkg
    shasum -a 256 Walnut-<version>.pkg
