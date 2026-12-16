class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.57.1/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "586ed3f844da5dba5b044abb0d1e9b1291dabe552f12a0d62ab479d5837591f9"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.57.1/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "db04d069b48c2d5c19851139ea9b92de7671ce1a5db958669721643d489f65f8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.57.1/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0901368f14b6100d837e2661ac699ec0ecb7865ae4831e20eea906f499cac7df"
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
