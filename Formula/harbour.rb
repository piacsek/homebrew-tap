class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.57.0/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "bd4e7835d32a9e86da3147334e3a4177c6f70db5e3b7d3d30cd973e8a2f4881f"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.57.0/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "dbb17f68332dc7f4c423600d35678f9e9d585edb0bb0f452e78bdb1b56dc4e6a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.57.0/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9333c701e00b1df9ff3b44f287abab69a2800686618eb085f66519b3559806e7"
    end
  end

  def install
    bin.install "harbour"
  end

  test do
    assert_equal "harbour #{version}\n", shell_output("#{bin}/harbour --version")
    assert_match "usage: harbour", shell_output("#{bin}/harbour bogus 2>&1", 1)
  end
end
