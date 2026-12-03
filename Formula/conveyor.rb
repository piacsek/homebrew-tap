class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.49.0/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "a4544a90544367ded15a9e60d103e2025be2fd6ad4d9d1e048b55004353d3819"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.49.0/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "cfc95fe8ec9a5f93ed94d3daea1364cbc26f4f74a85ffbac18e8398b30cc9ed6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.49.0/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6daf96aae57547cb3fd70f406f2cb03a5a114f4b1fc063ae0bcc4014bfb27bc3"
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
