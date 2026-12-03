class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.50.5/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "26e0547cf0979d343d469d7303472387416aeff3a52f372afd0b0844fe079f40"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.50.5/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "bda33130f9b056db066fc3d51bc62f4048ee2c8a36a88125542cd692ccd60f6b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.50.5/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9612e5f2c4824668b50fa84d996d1e855961d1ddad35fee74d393d06e0a7584c"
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
