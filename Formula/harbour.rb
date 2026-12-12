class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.66.3/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "ddea4d1ef5d43f05cb15ce18cf97d0d6d53f0ce4940d7b967833419f2f6bec91"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.66.3/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "5017fb5a620c2e8024ec83d3cc44b38d562587937e79cd3dbab98102267f7f81"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.66.3/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "38a9e4f8f9a0cd866d0be2eef2ad9cd02bd53ebd9d7f9ad94b582bccf1f59d6a"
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
