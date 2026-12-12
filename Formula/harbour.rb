class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.66.6/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "436176b867183093db1a8fca81e294ec7d35e215a37cf7c7a567e243f022a3c9"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.66.6/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "993cf2b9e29ca6308aa352a10b6c29c5d07e1c8f8a798b56abc1a21a11124c95"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.66.6/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a403518cc90faba02d79110a5c0e5ebae400c4c924139b512714b325f4335f95"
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
