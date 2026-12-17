class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.58.1/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "14121c0178a4e689e6d53cfe255606fa48e0f03e7508fa3fe2a6c1c057d3559e"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.58.1/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "1ab605d6f716f1a215c32aed366a9e7d02cd9c8a79764a10d01978e4b4e3f827"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.58.1/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "98a30c6ecb5f9647aaf6ea181bf01a74657e53f67ad3ab6a82c73507ffa15bc6"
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
