class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.48.0/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "2df89855449ee9f5bfa97596475b649f70de5a52a34fe4e28568e9de73768028"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.48.0/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "4ffe20f2b2e6cc5f8f572a2be7ace27878190fd102a4e6b8373e37c37542b930"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.48.0/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bc957abfd31a225ebee12ebcaeedfbd93428a0a74366eef07347ef2054e05d25"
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
