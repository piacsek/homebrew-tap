class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.50.1/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "73685df9a2dcffe9fdb2e457336a0c3eff59dbaa69c7a5c42b474914e26c0a4b"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.50.1/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "7939aa605192f4b4def7a3c8ba32bbc3fef8cdbaa2dfe7bb081c854675decf05"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.50.1/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "660ac22575224a64d9f4e6672fa6ec8a8e02c6da4329f21e3b0161c6f8892205"
    end
  end

  def install
    bin.install "harbour"
  end

  test do
    assert_equal "harbour #{version}\n", shell_output("#{bin}/harbour --version")
    assert_match "usage: harbour", shell_output("#{bin}/harbour bogus 2>&1", 1)
  end
end
