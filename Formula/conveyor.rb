class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.41.1/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "54182c357c4d35b6c5079941c95e8bff4635d127c0db0f74ca18501a89ea7fbd"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.41.1/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "bab12617e1ba3461eb065e9d2b012eabd955c5cf4138b8f9da4c479aebf14de1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.41.1/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2cda7a94cf4d9140ef500b44959f210e83f50b94e6862e3a998ec48cad936d26"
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
