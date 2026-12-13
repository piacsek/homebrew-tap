class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.56.0/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "44524754910cfe8eacc515f399692d9fd3705e0d8515f56003cb90477b75131c"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.56.0/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "3cbaf389c454bdbb1e1116f886331b608322bd13a2c47bd040a26db7856300d2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.56.0/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8a6e492da448d7a833f79d325beb14adc2ad81bc33666e459498cdcf8b37252f"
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
