class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.48.0/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "8d7ebd4aca7eea3181c8272e40ae3c2f8c3fea669c802cbaeade4948b99da680"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.48.0/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "1d1afc1c5a0cc1f6ae05d8d887df6984764cbd93b46b5b2959a2d533957c7882"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.48.0/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e6540c14c1384522eba136f8c6d16f7931a8a8484def7a57bef9fd43575d6907"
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
