# SPDX-License-Identifier: LGPL-2.0-or-later
class Granule < Formula
  desc "Encode WAV and raw PCM audio to MP3 with a Rust port of FLAME"
  homepage "https://github.com/djschilling/granule-mp3"
  license "LGPL-2.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/djschilling/granule-mp3/releases/download/v0.4.0/granule-0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "2fd4aee7279eb2b55e86a97dfc21605699a47c74f666ffbba218bb093bf28b23"
    end
    on_intel do
      url "https://github.com/djschilling/granule-mp3/releases/download/v0.4.0/granule-0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "0302bde6911fe6885ebc0a87393fa8118a8ca42d158b46e1e5dcba46ba98149a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/djschilling/granule-mp3/releases/download/v0.4.0/granule-0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a9d566e68ab9c03fd138a529a1af916f0c409f8737de0d98f1b088460253072f"
    end
    on_intel do
      url "https://github.com/djschilling/granule-mp3/releases/download/v0.4.0/granule-0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "31749a1d7a80374967830df6ccd09f4cbdc69eea6e7e3bfdb5ad19a73f977bc5"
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
