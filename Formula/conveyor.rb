class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.44.0/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "7968e82b59515f2553121b35a390b869489c485a671c4afe1dcdbf5b594c850b"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.44.0/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "3ebe0a2128cb3939d8680374ec69a3bb0fc44fffb27ff478aca985142732c2d9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.44.0/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1db97f9a96b7fb59504de1454decac5cc90b309a01105982805f123257c1d804"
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
