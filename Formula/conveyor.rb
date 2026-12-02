class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.45.0/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "8f34677966c9edc2e4caa3a875fd69542878c272625eb57c7cb51a6388fa6e5d"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.45.0/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "4914804fa87dbcd38285122543d013aacab4853c5fd442541a2dcd66d239a277"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.45.0/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "889bdd13f76b4eae69ee22470d656da0640007689f33a733d0aa3cef6c365943"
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
