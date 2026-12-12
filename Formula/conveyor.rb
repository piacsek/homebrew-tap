class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.54.4/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "6664de39852ff546b0043fc9b9190baa749b52692cc73975b43355208c34820e"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.54.4/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "281d98db3e5c2c2caba21ee1a8249b6f0f5c43cd7a769feb01774efd69ddde66"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.54.4/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8d380a608f5b20c070a3166eb5ccfea4c9e52add21fd0cbb30c93e6b33dcf8f5"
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
