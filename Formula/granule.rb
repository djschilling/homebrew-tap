# SPDX-License-Identifier: LGPL-2.0-or-later
class Granule < Formula
  desc "Encode WAV and raw PCM audio to MP3 with a Rust port of FLAME"
  homepage "https://github.com/djschilling/granule-mp3"
  license "LGPL-2.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/djschilling/granule-mp3/releases/download/v0.3.0/granule-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "3e97ece72c637e01bd180c768046e6cfa06d319764d9139d18d7fa82119031fd"
    end
    on_intel do
      url "https://github.com/djschilling/granule-mp3/releases/download/v0.3.0/granule-0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "852dc233e7124c50bb755c8f2894e5be705467d3ca480303d6ccadfaa1d847d4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/djschilling/granule-mp3/releases/download/v0.3.0/granule-0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b81f1c5cd7224cde93bf1642285ba91848948370239234edc3a5601d363a611a"
    end
    on_intel do
      url "https://github.com/djschilling/granule-mp3/releases/download/v0.3.0/granule-0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4080044fd44b2c93e12cd2ac286b4fe7c76e98c9b2218910c9ca8ac4d8efe239"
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
