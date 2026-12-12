class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.66.5/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "d3dc7f7013cf635d7ad89ccfa17944c11607d979ac327d3cafc48a23fb8b58c3"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.66.5/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "431037e4a902df09073e5b5e2cfdf3032cf8ba73c3688a94dcea6735c6e2dc6d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.66.5/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "771d18d44617e81f02f0a6682b6424b1f73058597b7b73646455cb1a53d12bb4"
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
