class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.70.0/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "8d43348b87e82295339b70a4f9c49346483f60827ae71047463b4e580d842483"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.70.0/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "1031f942d183db97578871e3f373091b132af7c7c1819b4531b1db044f68ec6f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.70.0/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "eaf87b5e7b1c96756bf5b264b44a0df2cf9010ad5d7475624a078aab69df6eb2"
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
