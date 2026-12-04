class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.49.0/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "a5c746926dd5b33f6f126278f6e72a0e2e82bb12cd5e16797fb5e1a718be2b0d"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.49.0/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "3f8b5426339c82b5102ab1dd4baa5a543280fb28907258da5c01dd9064b5e46a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.49.0/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "eee885c4b8f19e41e6b7fb3c5a3f15cb08937305e1aa7fe1b60f171b1064440a"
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
