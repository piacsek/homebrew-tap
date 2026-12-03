class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.50.8/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "336edf45df25b43a910f75c9578e193a02194295535f288262e576e197d9da2e"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.50.8/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "05dd404574eb4d4aa7c9b0ba03d1f26e3929b9838451149231e270726459bafb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.50.8/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7211e6cd4f7a10ef552586f6f290f898136614fe8d5317d660715b9b0d264a47"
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
