class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.61.0/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "76ad68fdebecafc386ea8b27aba61f4ce4f03f860b813c9f1436cadd97b56a7d"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.61.0/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "31f572faa7b6a0c2c9256e0df583cbff3d268d1eb053bf9b449c29ee3a952dbc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.61.0/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b912cd5f0bb26a0d6230fd9d3918f97350cd282bea158dd3d885d027598b7f5e"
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
