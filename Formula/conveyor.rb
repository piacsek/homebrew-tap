class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.54.2/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "2dd12febde7ebbd9012b1c06576bc13968202752a6ed883893ae0b2e1db5d992"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.54.2/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "58b175192d2759c7d0f98c9985ef2f656d52b01e33d472e687290082ed84fa07"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.54.2/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8c53fa404437b52bac82b530591602f3fcb59ba0fdbea63b3cf2d6bddecf8fc7"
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
