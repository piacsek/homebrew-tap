class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.53.0/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "02f1b8cc3a8c89b96f9b838edb5b7b260862b40cdef9e1c0cb443fb52edc246d"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.53.0/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "01ebc6f03f9f5085663326d1cdbccaa5001ad6f5db2d41398bfc853bba681bcb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.53.0/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a490c489cc8e68dfbd97dd9f216384768e47dd83baed3e8001045eaa1eab992d"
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
