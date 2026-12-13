class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.71.0/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "a1c619634d8f2f6ecbd5147bcc8662e5bf8e1bbb42a5df18d7ba26603ee0a6a0"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.71.0/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "8f6c74d8d124651066b9515d6738b51636382973b6ee44cce9b1e531d26a9cfe"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.71.0/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "050fd694333e471eac73495dbbc13505719a8f255bebaf9bad2d675e4eae2140"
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
