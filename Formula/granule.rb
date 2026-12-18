# SPDX-License-Identifier: LGPL-2.0-or-later
class Granule < Formula
  desc "Encode WAV and raw PCM audio to MP3 with a Rust port of FLAME"
  homepage "https://github.com/djschilling/granule-mp3"
  url "https://github.com/djschilling/granule-mp3/releases/download/v0.1.0/granule-0.1.0-source.tar.gz"
  version "0.1.0"
  sha256 "9c86176915bf08e550a2842d2bb9b3ace1e9069abe4b77dee365c2bd772ac501"
  license "LGPL-2.0-or-later"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args, "--offline"
  end

  test do
    assert_match "granule #{version}", shell_output("#{bin}/granule --version")
    (testpath/"silence.pcm").binwrite("\0" * 2304)
    system bin/"granule", "--raw", "--rate", "48000", "--channels", "1", "silence.pcm", "out.mp3"
    assert_equal "\xFF\xFB".b, (testpath/"out.mp3").binread(2)
  end
end
