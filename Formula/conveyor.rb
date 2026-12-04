class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.53.1/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "067e1860a444132187aca4eaf8bc482e11905e78ea839934a5c72ddf6754ca95"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.53.1/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "18a132b58fbaca39562f84aef99a41d127dd9a741700d264586b7a3164e0cbbd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.53.1/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "72ef48b70cef3e093e9763113b43fc12e82673966ef31684c40df9ec98f11587"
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
