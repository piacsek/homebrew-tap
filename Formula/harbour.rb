class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.64.0/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "ae5a1daac45baf8e66e9bbe7728d3d2167e2a8591f5abc1fc36919ee8bb216d8"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.64.0/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "03f27579e4ac8ec3cc013cb1160e85f34fc0afa474ffed7ed6c2e3d03415a222"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.64.0/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3b45ee0c848e21e0f8da62f2379ec248151ecf9d984c53393f2af27af0ea02c2"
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
