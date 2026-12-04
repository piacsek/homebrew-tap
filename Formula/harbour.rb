class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.59.0/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "78f193b5b5f7a13223d5ff58829ad06e01e4c6b6da8c7b4e925808d787963b6a"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.59.0/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "4057b12f84f3f66301e65022685182bb2ab35ffae0d6aa8d5cf4b9448513d6a3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.59.0/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "07a0859e3ba61971642c50974ed24b1af137bb38ff6c383e549365d8732962e1"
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
