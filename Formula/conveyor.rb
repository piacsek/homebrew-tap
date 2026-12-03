class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.50.6/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "01c306bf2174353fc89968cb7d73fdb19ed8e58a44485c282264fa39ad062bbd"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.50.6/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "1c8d3c3abca228bc79ff0bf7b63c58d40437730939f8e192335bb2f52737aefd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.50.6/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e8bc467ed6bbdc3419e3b720e25a1ab65f4b277c5a769b64d3d80a7280473a5c"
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
