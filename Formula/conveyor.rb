class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.65.0/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "55229406f42da36fc7fe0068ad020d203f2d8807e7f43bfffa0f546bb97ad7c7"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.65.0/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "eeda64c52ad28e5f79974bf924f1a12da03f2097c02fabbebf8ecbf2ead40ae2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.65.0/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "92404e35a3fb8814f18f8a5263867c325e7cb58c27731678cbdbd63993c7bb46"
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
