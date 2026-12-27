# SPDX-License-Identifier: LGPL-2.0-or-later
class Granule < Formula
  desc "Encode WAV and raw PCM audio to MP3 with a Rust port of FLAME"
  homepage "https://github.com/djschilling/granule-mp3"
  license "LGPL-2.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/djschilling/granule-mp3/releases/download/v0.5.1/granule-0.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "9a247694e59fbff960cf3df905f379dd2c4c0ba49c7a878d2a445188b0ee2bca"
    end
    on_intel do
      url "https://github.com/djschilling/granule-mp3/releases/download/v0.5.1/granule-0.5.1-x86_64-apple-darwin.tar.gz"
      sha256 "649d5d5b0659922c6fa34c54a7960a86d586d39a1be1f74935cc2cafdbb07f05"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/djschilling/granule-mp3/releases/download/v0.5.1/granule-0.5.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6d30bbd7e777e1a873cef08192436d1c97f8a8cf42077c20a927447f56258d22"
    end
    on_intel do
      url "https://github.com/djschilling/granule-mp3/releases/download/v0.5.1/granule-0.5.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8ff039ffbd8720462143f4a7081aa60836ebe20c2e0bf78e45fb8cfea33bd295"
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
