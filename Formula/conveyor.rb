class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.54.1/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "798ecfd820b53debc11697520967b85081893aad31fabe8810a74bedb8c46bba"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.54.1/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "6601a04a1f0ab6ad5253aeb8659ddeab6b1db1468820eee25ce3741a2afc13ab"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.54.1/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cc839f339ba9a7b40491853d7c0037fbc815aebbb1b2fa17c42b120a6b4531ec"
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
