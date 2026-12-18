class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.75.4/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "9f2842fdf22d606c23e990626799ec45e25cf63a1d75b41d0c15bd903f9612da"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.75.4/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "38cfd5b83c1d59e9503fbca14c605ce1a63bf04789a9f03c4bb932659d527018"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.75.4/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ec1c47d66366f89e4687a5a51d0a2b9aa3dccbb02f5d5d37d8e27f7954afb64e"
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
