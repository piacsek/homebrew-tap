class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.50.1/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "25f8d9d0b8f59a65399c9e9ff56ddd94a38331accbcb2780d79da66614cad716"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.50.1/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "7954dc5612bb2449e8d71d5fb63c1dd89e8839c5649abb9ecf4f5464cd9685b8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.50.1/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0d28b30bbe9da7bc412f7bcb84a8a1ae10d499d61621daab983a5c4ef272d4bb"
    end
  end

  def install
    bin.install "conveyor"
  end

  test do
    assert_match "usage", shell_output("#{bin}/conveyor bogus 2>&1", 1)
    assert_match "[prs]", shell_output("#{bin}/conveyor config")
  end
end
