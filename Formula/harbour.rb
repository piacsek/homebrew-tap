class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.65.0/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "66f413b7f5ab828fd56702407beac1cc74c656e0fe510ee6843b81f86118d748"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.65.0/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "8f3a482b0f629c31451edec4a89b9bd13bf57dcd9fa3665b1823251f13353b05"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.65.0/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6ade7d96e215a6512da4ec5ba80007ef894904f1ee265b9357f627a0c56616d0"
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
