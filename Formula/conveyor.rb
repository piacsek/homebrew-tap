class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.50.4/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "a27958881efe7cc5a42ab8fbb891e9ff9893a943d1ef7b641f2c7e7199cb01dc"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.50.4/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "0a176c4c405d13b224527a5c1fdafd5992cb986829991eb8414d083db1674d55"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.50.4/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e2e8e496cbce27626100c35fd7d0c1fd25194e1ff863754cc2a7506d1245f37f"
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
