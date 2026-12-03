class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.47.1/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "1e69f6cbc647a4a42988ef5235641b094d437c804e1b4f04fdf041223b5d3aab"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.47.1/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "fc3630e865360857d32005211ccaa32ab3386f38fde6c28c38c0c73d33f48044"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.47.1/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9929657db670d09efdf3f9e6cee714d4e8ec5cce68b1e1bc861c5cff50cb155b"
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
