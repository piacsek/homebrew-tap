class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.47.0/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "f12e68caa4ff5c87c790e9723df414770ccf12876f37a427186043138e4a8892"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.47.0/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "2d330a80632cd156c1e18398b88718f0ca135d6025ffefb2035bf65ca97597b8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.47.0/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "57b56f111e77004b8b48a0cdf9f3edd06bb79f001638b108e66859943af3b0df"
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
