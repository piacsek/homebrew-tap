class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.50.7/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "cc260b1174ad6756713b865378a507c6aa690c99c406d7b481b8dcd9e1f0cf3b"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.50.7/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "0d5279d1310e2f411454c6f67d93ac503436e590c9c359585a8be442c52edea7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.50.7/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dc0b0136a3fea1835e3c087203cc7f25ac21cfa58a844470919f210bdf80be2a"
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
