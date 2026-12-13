class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.75.0/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "8bf296fa62034ce2b64b6ced8b808cc5ae1c9b85509cfd80cae09cf6beaffb97"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.75.0/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "501e07b4e227c897ce690de5dfc029a321ef101d7cfe71557da85b061378a6da"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.75.0/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a943a70586465531d070ccff7c1397552d1c23cd809798ad7499f6ad57735a9b"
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
