class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.59.0/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "fca40b6c3fcfbd3b2f54a20f7358d7c6032a0de758fe76438dadaa3c99d707ef"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.59.0/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "549ec822a82419b5c888143a728588764da26259433ec4a2f5c0fffb60141683"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.59.0/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a92166f9446fb968414d201081ce7678fd4c894bc7b0597677fb2e7b58b54e98"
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
