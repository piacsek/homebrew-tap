class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.67.3/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "6d2187223995d29b65a114ef9bfcb21ae9e21711ac929c2ed0ebc07b5183fbcf"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.67.3/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "b2b1c3cd3b37601436b88099d20b03185a0aea2942b15433d901e3a1c91f62dc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.67.3/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c054e39d9bff6d6bb3fe204eda4d9277dab27b65c39a1029637c41eccc763840"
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
