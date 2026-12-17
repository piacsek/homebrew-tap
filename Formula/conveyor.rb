class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.60.0/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "921f6b3477b242547302818b8336fb03aa3dc339b118ff859bc8317cb8b29d69"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.60.0/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "7e9cb78917eefb4f6f1ae52bea0b4a17f6369b16c2d4ba5cd233c1a4e40fd028"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.60.0/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "52f24e3483e990e1c8b99feb07a5ac190d748340189f68579fb97940f3c78402"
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
