class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.50.2/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "8afdc87a5a52b5acee9e6c27ad47b208f9d23f60e012f16d764bade946d14089"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.50.2/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "5d050fff0fdd91bd4ceae11d1d4c4f4306f016eaee5acb61613ea86e76694a6b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.50.2/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "008df7a35c4be5ead07b9589a508a4b474e2f3d94f91c7bfdad5ca1bf3e81c1d"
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
