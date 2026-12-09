class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.63.2/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "b78a80deffdb39d35a800bba377a521e9f02271ab769a878bbcee86eddd47776"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.63.2/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "643f9d039974e374a6972a9714b398476d4b90f121ed9c52835c25788f7ba30e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.63.2/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9944f2ecf53909c1189e79e37835fdc301d99527591e25bc2efdc5e22d4cd1e0"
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
