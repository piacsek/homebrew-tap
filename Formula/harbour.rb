class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.63.1/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "634e2d187dabc0bb9901bcf520f8cf5e12231213e6877c96d96eb0b7781d8776"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.63.1/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "ebcca01c1a51f94f8da8e7e620c894d9b679d95537e13771bd1994ad6b84e441"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.63.1/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "16e73109b2ea90b8785894a8b2c45f8d4decfa4fa5707d105bf7e7b610ea8935"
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
