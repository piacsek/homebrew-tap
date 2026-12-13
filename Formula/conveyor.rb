class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.56.2/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "9f7556dd82bb78344050baeb104eff479111f9ffd27f3c74a0858f9f67ec7ba0"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.56.2/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "8a2df6818b7b4dfd0cb212e17a552118fb09a5475f545e1e7e31396d2b8e13c2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.56.2/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "41003f8f039b67b17d542e0869876da04d9fa6513c3b8c6770a29765637be72f"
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
