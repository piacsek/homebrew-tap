class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.62.0/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "e06865b1ae8bfff145d9f4c45b3e2032a46a3167474de06468e59f839fcdd392"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.62.0/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "2a2db65a447394009cfcf017e5db3b7f271dc193b2d4478dda2491dc2964097b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.62.0/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ae5fbf6af7edfef64f9a25aa3c4064a3166e02ffff2ecb9d6f0345ac12a147d5"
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
