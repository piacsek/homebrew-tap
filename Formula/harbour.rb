class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.72.0/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "ad969299642b504ed85138047c3bfe2fcecd487f40c54f1674c34b1da527a773"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.72.0/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "89e55127042a45db7e20ab9eb7ae755158be3cb9a32496dfd7e20ee069abb0dd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.72.0/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2814bb3b036d1f928e6f9f867cc28bff48bdd96f44c472f0b376784a4d77bb4d"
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
