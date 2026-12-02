class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.43.0/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "72d3c5495fc7192151a1fee4ae08587fba254bcec63304382d089c99622628a5"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.43.0/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "d1021fed7c0a6669fdc6107d414b5dc0fd0ab4e7e71c50e1ccc6abffb13ee723"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.43.0/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a3eaf43bc5a4f7d7673dfc32c4378bd952bbe759dc492f1a3a516b2b946b1624"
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
