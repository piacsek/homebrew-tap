class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.53.0/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "8b2c6836630faaef162f94b5aad001ff866b44b7d0fa42e411902acb5a198729"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.53.0/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "259bb1b0ff76797e1c5310bbc696a1da66a3f9ef22feac534214ac9529a5f8c2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.53.0/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "df952c27b679acf5e954dcfc814ec49c16f79507f23fce5b7b0c81d9a196d909"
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
