class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.50.0/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "fcd419604c8c28bdffd4b4fb80046ea3699f6b8f5729ab89bf74bc3f4f4370f5"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.50.0/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "b30efaf03d6dd39c48d44a3048978eb28358024118b6d699e66a4920f468d292"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.50.0/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a6e6d7ecbd798c4e14f35d55c21cdc684b222eca1a7e431a3a64b202787dd2d5"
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
