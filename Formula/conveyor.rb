class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.48.1/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "cc84a2ee7d998cbf736484e4ac62b15c979807db3a26e322801cc1708720ff98"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.48.1/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "725df53a4139ad6ecc7f6533139a8752e6b208f97d2e10f2ccf30a9597001dad"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.48.1/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "be7fa7ffdfb35fa1f25ab4c593a46b08f9edc24f1b96c4a08751196fa38dd14d"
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
