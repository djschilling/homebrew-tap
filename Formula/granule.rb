# SPDX-License-Identifier: LGPL-2.0-or-later
class Granule < Formula
  desc "Encode WAV and raw PCM audio to MP3 with a Rust port of FLAME"
  homepage "https://github.com/djschilling/granule-mp3"
  license "LGPL-2.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/djschilling/granule-mp3/releases/download/v0.6.0/granule-0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "8a9ad42c30ca86635f155aab8455a8e3390633796b514948892f77e0d715f44e"
    end
    on_intel do
      url "https://github.com/djschilling/granule-mp3/releases/download/v0.6.0/granule-0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "074144876bd05fcf481e19d08747cb2ce9f53c0f9b0c42a3fe376519135732f6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/djschilling/granule-mp3/releases/download/v0.6.0/granule-0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "488963c8ff4476592dad65b21ccf8e294fd001b3b76cbc7bf2cb24bc46bc0bf1"
    end
    on_intel do
      url "https://github.com/djschilling/granule-mp3/releases/download/v0.6.0/granule-0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "17102faae8a3a3ba581166ee72535e9f01d4df2d4c93a576d0ebef7e00f2b573"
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
