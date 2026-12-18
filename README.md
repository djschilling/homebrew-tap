# Homebrew tap for Granule

[Granule](https://github.com/djschilling/granule-mp3) is a Rust port of Marco Arment's [FLAME](https://github.com/marcoarment/flame) MP3 encoder, based on [LAME](https://lame.sourceforge.io/).

## Install on macOS or Linux

```sh
brew install djschilling/tap/granule
granule --version
granule -b 96 input.wav output.mp3
```

Homebrew installs a checksummed release binary on Apple Silicon, Intel Macs and x86-64 Linux. On ARM64 Linux, version 0.1.0 builds from the matching source archive with Rust. Use a 16-bit PCM WAV file or see the [usage guide](https://github.com/djschilling/granule-mp3/blob/main/docs/usage.md) for PCM pipes.

Run `brew upgrade djschilling/tap/granule` to update or `brew uninstall djschilling/tap/granule` to remove it.

## Maintenance

Copy the generated formula from the matching Granule release workflow into `Formula/granule.rb`. Verify each archive hash against the published `SHA256SUMS`. CI installs the formula and tests MP3 encoding on macOS and Linux.

[LGPL-2.0-or-later](COPYING) · [Granule credits and notices](https://github.com/djschilling/granule-mp3/blob/main/NOTICE.md)
