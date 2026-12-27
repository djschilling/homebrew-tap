# Homebrew tap for Granule

[Granule](https://github.com/djschilling/granule-mp3) is a Rust port of Marco Arment's [FLAME](https://github.com/marcoarment/flame) MP3 encoder, based on [LAME](https://lame.sourceforge.io/).

## Install on macOS or Linux

```sh
brew install djschilling/tap/granule
granule --version
granule -b 96 input.wav output.mp3
```

Homebrew verifies and installs a prebuilt Granule binary on macOS and Linux, on both ARM64 and x86-64. No Rust toolchain is required.

Granule 0.6.0 automatically uses AVX2 and FMA on compatible x86-64 CPUs. Encode WAV and RF64 files individually or concurrently with `--batch out --jobs auto` and add cover art and chapters. See the [usage guide](https://github.com/djschilling/granule-mp3/blob/v0.6.0/docs/usage.md) for PCM pipes, JSON statistics and podcast metadata.

Run `brew upgrade djschilling/tap/granule` to update or `brew uninstall djschilling/tap/granule` to remove it.

## Maintenance

Copy the generated formula from the matching Granule release workflow into `Formula/granule.rb`. Verify each archive hash against the published `SHA256SUMS`. CI installs the formula and tests MP3 encoding on macOS and Linux.

[LGPL-2.0-or-later](COPYING) · [Granule credits and notices](https://github.com/djschilling/granule-mp3/blob/main/NOTICE.md)
