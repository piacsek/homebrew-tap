class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.54.0/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "6d1620995a21616f21b8b98c2252bb11a80cb33010eb3169da5641b32b654f00"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.54.0/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "882aa0e31aa536e906b93be44378fd93b2950449ecc5c88d8dee7cd32d117bd4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.54.0/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fd0629c97c8535f0e2769ee9e18e07ba1ee39433edb91de0a4d3428bf997a2f8"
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
