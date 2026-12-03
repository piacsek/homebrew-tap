class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.50.3/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "253de4624cfc21b04cdf5c8312a70d7f509700362548fdd248768501ff70225c"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.50.3/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "e364a1a0bbb68d3d852cb1ce4a28b6094bf50628d73279edbae2f5fb85b0671a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.50.3/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4b339b9050bc37e9fe09184f2fb0681c86185d447e29879caf7c3df4812d4654"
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
