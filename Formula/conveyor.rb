class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.46.0/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "b2e3fc501dc400a6b82fa76ceceaa06e4716c46f7337f5f53516b78819ef2b3b"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.46.0/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "ab7ed425c0063bbe26e2271aeb8dc4575ac8833cfbea23af053871a7babeed8c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.46.0/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "44d8350657a49b1922e7a79dfda728ee02eafdc095bc335f7c2860a387114273"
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
