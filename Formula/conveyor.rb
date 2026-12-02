class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.41.2/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "7ce08014f3940cc530f72ff0b96d78383a1257a56f5ed0dfceef715f339d1be9"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.41.2/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "e01207a01fbca2069ffc57d79ac6518e8c006ba362470d3863a0c251e9b73df7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.41.2/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7be83f12f9044f41adb76d81130363c78c20669266fec601a2a14e40b1969f98"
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
