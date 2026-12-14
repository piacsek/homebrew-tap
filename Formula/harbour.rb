class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.75.2/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "70da79a3821d6918b9afe5b2da1c663d0bf1f255321af7386e5135df60a33f1e"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.75.2/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "81fb2af243fabf1ed9ebf76a779d84f78fe87dee65b87276da1bc148deda84a0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.75.2/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "aa0df49212830f8daa134842e08a43cb858d57886dd24c6d83acf13476c799cb"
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
