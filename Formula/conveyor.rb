class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.52.0/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "c0a8890a1ace119838ed2b4c753e6c9e6b868156847384f3c7a7097b7fc014a9"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.52.0/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "08733ef0df8088ae06f0bd7e90beeccd96e76ba511b12576da8cd1cec7defe45"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.52.0/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "feb2d86cf6c58d371c5e46d55a441c5896e4c41d0ad528c3a13a68b8e5118c93"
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
