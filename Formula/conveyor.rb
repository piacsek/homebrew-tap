class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.56.1/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "b0c11da2f3e357b9c301a0fcb87886fe0927bc3acd4b5fd545aaac53770ba29c"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.56.1/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "72b5fb6196f249f3337f6bf2445fa1ce890a4e254e0cc84aaf00f95d2c31f267"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.56.1/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "202c63dec9855fdbb7dfdf66e0c6f01a5345aa01e0843f852465b38e778670c2"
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
