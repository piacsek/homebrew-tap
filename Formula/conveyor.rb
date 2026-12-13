class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.54.8/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "215c7aec0faaf69ea085204a6b6f0a0978a3d891359d0ffc6430137205af3bd4"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.54.8/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "76abd718144709b0193055e7dfb6aef54a7237fc2b1e182dc327d941777e5283"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.54.8/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cf0903a0ddbc5325a6d47a1f36eed599b19ec73f6fa9213da9cfb7da3a42ecf9"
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
