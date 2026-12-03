class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.52.1/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "164e6d38be25ecbcfce309c469d0a900ea8428d3f433d5350207c43f4bf0e620"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.52.1/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "bf891c566c9753f22b9664cbf3f16970e417ba07ff726aac205d01686ae76870"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.52.1/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6427cf6442c4fadbafca89b3dac8f1e4e6230521de9e4f24b8dac30e8697d766"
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
