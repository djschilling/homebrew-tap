# SPDX-License-Identifier: LGPL-2.0-or-later
class Granule < Formula
  desc "Encode WAV and raw PCM audio to MP3 with a Rust port of FLAME"
  homepage "https://github.com/djschilling/granule-mp3"
  license "LGPL-2.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/djschilling/granule-mp3/releases/download/v0.4.2/granule-0.4.2-aarch64-apple-darwin.tar.gz"
      sha256 "3f9303c820217ddfe845fe4105aff6a8b31befc56c5a58b1ca4e48c52230f062"
    end
    on_intel do
      url "https://github.com/djschilling/granule-mp3/releases/download/v0.4.2/granule-0.4.2-x86_64-apple-darwin.tar.gz"
      sha256 "4f9c2e13a2610786b9781e933dd654f8959fa0b960c011337e549cb0abbf539b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/djschilling/granule-mp3/releases/download/v0.4.2/granule-0.4.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "34f59a8033ddf840de74a6855f3d5a0788cb87772096d1e328ce1434ef6350c0"
    end
    on_intel do
      url "https://github.com/djschilling/granule-mp3/releases/download/v0.4.2/granule-0.4.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "257ae7fbdd082ec7be49c3a85a0288925bbebf19d142edda2d81ff7a30a7a3f6"
    end
  end

  def install
    bin.install "granule"
    doc.install "BUILD.txt", "COPYING", "LICENSING.md", "NOTICE.md"
  end

  test do
    assert_match "granule #{version}", shell_output("#{bin}/granule --version")
    (testpath/"silence.pcm").binwrite("\0" * 2304)
    system bin/"granule", "--raw", "--rate", "48000", "--channels", "1", "silence.pcm", "out.mp3"
    assert_equal "\xFF\xFB".b, (testpath/"out.mp3").binread(2)
  end
end
