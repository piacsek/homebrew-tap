class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.55.0/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "818f8b09f402dfe232a0173ea05990cbc5b129103510150c71cad8c706ffbb90"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.55.0/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "812f9d30bfa4b209ac0c7121b8d467e13fde7259a2d384bfe8b89dabca5f5e40"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.55.0/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "831a3a8a1cf7ee9307853ee99bbf39f01c6a981716b2365a6a72532461ff6777"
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
