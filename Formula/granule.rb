# SPDX-License-Identifier: LGPL-2.0-or-later
class Granule < Formula
  desc "Encode WAV and raw PCM audio to MP3 with a Rust port of FLAME"
  homepage "https://github.com/djschilling/granule-mp3"
  license "LGPL-2.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/djschilling/granule-mp3/releases/download/v0.4.1/granule-0.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "4af11d22c1b15dc6d7157643f0d96f5a18c61ecd6f017409721078d126313b5e"
    end
    on_intel do
      url "https://github.com/djschilling/granule-mp3/releases/download/v0.4.1/granule-0.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "62723a9c9a618152d038a8fa8a89aab2c02367121fcee7e0cfdc37a6fbe63388"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/djschilling/granule-mp3/releases/download/v0.4.1/granule-0.4.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "abd97c0109d40ce8146212fd64f0b56880b3042cb4b715d20ef891c0e9534629"
    end
    on_intel do
      url "https://github.com/djschilling/granule-mp3/releases/download/v0.4.1/granule-0.4.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "36d79359deb9ef80a50c4a8a068f2ab4d06a587d3d379dcd911db17f3d841b01"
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
