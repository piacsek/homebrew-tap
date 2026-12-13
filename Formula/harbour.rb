class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.68.0/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "d19720c304975809287c0864fb75d4b6125703228d5068897739d6309905c23d"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.68.0/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "73c8abb325b196d352494627f4e5fbd834ee984512c577ee9f30e99b1641e4ba"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.68.0/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d691fb357245e153dcacc37fe509a28da752bab5c0d25903e0306de965669f1d"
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
