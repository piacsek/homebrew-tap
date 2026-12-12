class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.66.4/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "cf1e0c095ce810bdf013265d80a6fe62dd7349add95c58c3e645e62227d9c1ae"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.66.4/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "9d451bd80ff8e247055ba98b97282b4066df7aa070f8096a71747262a01cc72d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.66.4/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "19d4fb19ccde2fd544ded9231d0cb42971eb0be1a926f166944222fdbfc4bed2"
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
