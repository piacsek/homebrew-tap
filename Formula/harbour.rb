class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.73.0/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "1a5c0965a3a239a1e678943874e3b5f957faff1701e8ce1065526fb0953887ff"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.73.0/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "3cd31d1138a50f1e2793bbb3c17b57907a1f957f41802dbc2cf8b28767b5165a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.73.0/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "86d15c63fc661749771932ff6a7c969b21ab7b6abb6baa864c02864a6b790602"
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
