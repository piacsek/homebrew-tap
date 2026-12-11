class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.65.1/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "1dcaaf6df0df44a052fca2b299c520c624217196a697c562cb43037e318e772e"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.65.1/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "ecd49bee47bff62395a7e93f58b94c74bf79854778486f0fd59ba3a5ac7a047c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.65.1/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "06497a98eb72ade8103153814fd59e698f0921f61238073d4fbe6a05a13293e4"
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
