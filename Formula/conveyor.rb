class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.63.1/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "174172d2df009806b74097263e358cb5c37d637d62743579dc1c96a3f75fc8f6"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.63.1/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "22a3325094d84cd427253d5ab1179620183c8ad2c1aa3ce640cc6b697a71a547"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.63.1/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a032d8dd6137ab995f131443511fd6811f0ff7d7f56b697902303ff81c973ad8"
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
