class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.66.1/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "77bce62c0748d93ca9330167fb15d0563e92c8e59c439b43d4660ccf7427e5ed"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.66.1/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "09020084c6ae3f62d814cdbdf4893e2e66baf4e329559fdfeee81a06252069e7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.66.1/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "26ef9b37bf2b9ad8dafd847b7532b05e0eb0c35b418b2fd12cdcaa99f130c3a8"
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
