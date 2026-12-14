class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.56.3/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "e53b9077ca5c5ad540a4affc196cd23b8ad6b737b4d71bc68a6521b5d583b532"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.56.3/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "b228b8a884f2d4d6180ed31ade7c952d665a78290a851beecba23f68f47b0a62"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.56.3/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cc2b15be2f6a7f26656bc2321b85feffb0296d9cde98da8bfa23a291aedabeb8"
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
