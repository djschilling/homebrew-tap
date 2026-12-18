# SPDX-License-Identifier: LGPL-2.0-or-later
class Granule < Formula
  desc "Encode WAV and raw PCM audio to MP3 with a Rust port of FLAME"
  homepage "https://github.com/djschilling/granule-mp3"
  license "LGPL-2.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/djschilling/granule-mp3/releases/download/v0.1.0/granule-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "45f37f259b2955e179bd4bcfd079e2bebcbff14d438e8c977aa6d3750b7a08a6"
    end
    on_intel do
      url "https://github.com/djschilling/granule-mp3/releases/download/v0.1.0/granule-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "72a69930595c6bc15c8c46ef56e95c87dca59ccdc271d0ceb86ee6dc0065dd2d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/djschilling/granule-mp3/releases/download/v0.1.0/granule-0.1.0-source.tar.gz"
      sha256 "9c86176915bf08e550a2842d2bb9b3ace1e9069abe4b77dee365c2bd772ac501"

      depends_on "rust" => :build
    end
    on_intel do
      url "https://github.com/djschilling/granule-mp3/releases/download/v0.1.0/granule-0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "130025c4b4b528c4b14fc121c05c08afd045b3e3a8c5430c0df014b02efdaca1"
    end
  end

  def install
    if OS.linux? && Hardware::CPU.arm?
      system "cargo", "install", *std_cargo_args, "--offline"
    else
      bin.install "granule"
      doc.install "BUILD.txt", "COPYING", "LICENSING.md", "NOTICE.md"
    end
  end

  test do
    assert_match "granule #{version}", shell_output("#{bin}/granule --version")
    (testpath/"silence.pcm").binwrite("\0" * 2304)
    system bin/"granule", "--raw", "--rate", "48000", "--channels", "1", "silence.pcm", "out.mp3"
    assert_equal "\xFF\xFB".b, (testpath/"out.mp3").binread(2)
  end
end
