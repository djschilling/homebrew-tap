# SPDX-License-Identifier: LGPL-2.0-or-later
class Granule < Formula
  desc "Encode WAV and raw PCM audio to MP3 with a Rust port of FLAME"
  homepage "https://github.com/djschilling/granule-mp3"
  license "LGPL-2.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/djschilling/granule-mp3/releases/download/v0.5.0/granule-0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "06f04918c4e526c5c1cadfd506349b77dc9a9098b49708f892868a1b80947372"
    end
    on_intel do
      url "https://github.com/djschilling/granule-mp3/releases/download/v0.5.0/granule-0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "9f6c86e269a29462eeb04f41133729351c786c6ca9fd46bbb5f5784e36986213"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/djschilling/granule-mp3/releases/download/v0.5.0/granule-0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "957809f7ec3a548e7757d46897961e67e9fdf5c24a60ecc5df227e9807171aa7"
    end
    on_intel do
      url "https://github.com/djschilling/granule-mp3/releases/download/v0.5.0/granule-0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2cb75d034a27875506650da09e75bd63a6a0d8ea6b6420a208aeae6ff185f90b"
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
