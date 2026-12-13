class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.54.6/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "bbeda8db70a1be4cad3f138c88e9c2f782349e087397fe1362f9984c63223a67"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.54.6/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "61e1c67e0a0d1a012155d68158d032aec5f90dbde37743f9d589ef0a55578f88"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.54.6/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "28238cc1b71eb742b56acf72a2034a5897e558d692449dc8b9d86b4cf875c932"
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
