class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.54.3/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "60426c9e4b420aa07f81e06fe0bb978622c4e2b48b4428a8dfd32850ebc64c3e"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.54.3/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "059a2d0b0e417fad578e799ec44d4b38862dbd867604715e92fe08f3121a4362"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.54.3/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "82b4b351ba3cce2056bd3848ab6c3aa358fa92778ed080005b0c9a32d985116e"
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
