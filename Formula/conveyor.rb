class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.64.0/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "93dfb3fe6a1e418cde779c5a0d427fdf32db909e95614f7c6e4dd3bfa01fe271"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.64.0/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "1c592fae03298cd82606acff52a1efdb15a5abef8086e89691e1e381fd90ed77"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.64.0/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1291359cceef3b20c0e1541b8829cf8fd7287bb90c34115c9db4cc7e8b438ba5"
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
