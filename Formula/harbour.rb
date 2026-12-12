class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.67.0/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "8790736161c23ffd394311cd0e4b56b5efbba530a96048fdd435ac1beee90f6a"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.67.0/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "3ca4c1960d110b9e6fa5b30c11d694a0e7a39d7ef61e807875fe27d623ff6292"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.67.0/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5a1f495f4266aba56da9557679a9fdb3429365dcfc3024bf13fea2f75e1a9363"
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
