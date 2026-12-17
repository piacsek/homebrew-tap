class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.58.0/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "f43068440acf60a83a6ee14710e297b01d4cff183449346af228f55b5fe4d0cd"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.58.0/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "2ded9ea2bc19e08fa050c328713deb24be6ee51553ea5683516940f86c454351"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.58.0/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b69e7859aaa061b7da0d3feba71476da15600d0bf312b2e70f299a68f71bab54"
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
