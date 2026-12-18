class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.66.0/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "17ba60567f694e12f5ea7eb0c9d2a79af676007334687ad73137abe0a8e375bc"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.66.0/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "2f23f16b2a0b1cc76a024633312f08dc64851fbabecd3fcfdacfe62fb03fd938"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.66.0/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2cd568b155662fcf7b8b80515584d74f679ab56b1b1270e81eeaaf9fc7f149c0"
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
