class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.51.0/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "b85e54a64d2102a8cfbed05230372e3d701f1c3999b6232bff9607d8dd56f47e"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.51.0/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "0f40fa95038c3433eea10b44d8d4a07627bfbee89a97a2320b3122fc0285021b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.51.0/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "165dda3ffcd723f2be88061d5c5f58061b6d031e1b5d8078d632678ec610846e"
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
