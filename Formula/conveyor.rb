class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.57.0/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "5ee6cbce5e77e0e1bcf924db2e5cd3fba8d309d6f51db1143c495a98c49d6de8"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.57.0/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "816d6acbe5c1c27719a7c1751d53a79688be14eb9dfc8ba96c5c1a7fd1feb86b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.57.0/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a4048152e0df26b3bd38325a46dfdaa160e7b3dc92a10fde917484a90277057d"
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
