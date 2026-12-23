# eyadsibai/homebrew-tap

Homebrew packages for [Rimokon](https://github.com/eyadsibai/rimokon) (until v0.12.0 it was called Beam): one remote for LG, Samsung, Android/Google and DLNA TVs and network speakers.

On a Mac or on Linux, the commands:

```sh
brew install eyadsibai/tap/rimokon
```

On a Mac, the menu-bar app, which brings the commands too:

```sh
brew install --cask eyadsibai/tap/rimokon
```

Then:

```sh
rimokon setup
```

## Do you have Beam?

```sh
brew update
brew trust eyadsibai/tap
brew upgrade
```

Newer versions of Homebrew skip packages from a tap you haven't trusted, and don't tell you: without the second line you may stay on v0.12.0. You need it only once. It lets Homebrew use the package files from this tap.

That brings you the new version under the old names, `beam-tv` and `beam`. Your settings and TVs stay, and `beam` still works as a command. You can move to the new name whenever you like. Homebrew shows the steps:

```sh
brew info eyadsibai/tap/beam-tv
brew info --cask eyadsibai/tap/beam
```

## Changes

The files here are written by [Rimokon's release](https://github.com/eyadsibai/rimokon/tree/main/packaging/homebrew). Please send issues and changes [there](https://github.com/eyadsibai/rimokon/issues).
