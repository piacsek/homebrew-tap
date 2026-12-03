class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.50.0/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "5eb1f3bbc5e3f08a9d4945de5f762c27ec841d64e29b84820a764d54a25d228a"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.50.0/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "803a9e94fcc4ecbb7c93c47a378fd8a77a925d57bf3cd82e90c9325e2d4f14b4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.50.0/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "aad57609956463cfee7cb94cfab1cd9df49bb9567b54c5de3816abc511ce7119"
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
