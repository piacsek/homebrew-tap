class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.58.0/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "5c475be32809a2116fa2bb20ae3c2b3266017032d0ad188ef591e4f0be106754"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.58.0/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "d266e61c5b3a819b272421c78e033f6968ad28b695f376a9c95943b73ac1493e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.58.0/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a8810fcbc376e44b59bea9610a5696c2f45948c87cb9ba3cd632619fea27814b"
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
