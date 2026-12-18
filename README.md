# Homebrew tap for Granule

[Granule](https://github.com/djschilling/granule-mp3) is a Rust port of Marco Arment's [FLAME](https://github.com/marcoarment/flame) MP3 encoder, based on [LAME](https://lame.sourceforge.io/).

## Install on macOS or Linux

```sh
brew install djschilling/tap/granule
granule --version
granule -b 96 input.wav output.mp3
```

Homebrew builds the CLI from the checksummed release source with Rust. Use a 16-bit PCM WAV file or see the [usage guide](https://github.com/djschilling/granule-mp3/blob/main/docs/usage.md) for PCM pipes.

Run `brew upgrade djschilling/tap/granule` to update or `brew uninstall djschilling/tap/granule` to remove it.

## Maintenance

Copy the generated formula from the matching Granule release workflow into `Formula/granule.rb`. Verify its source hash against the published `SHA256SUMS`. CI builds the formula and tests MP3 encoding on macOS and Linux.

[LGPL-2.0-or-later](COPYING) · [Granule credits and notices](https://github.com/djschilling/granule-mp3/blob/main/NOTICE.md)
