class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.75.1/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "0da7c16364ffe81beff4eb3fde1aac1110542c8d14b35a297692936df8bad8ef"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.75.1/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "103f494ccfe8223a938cfb3dfd1a988e249195a71a22883d290450f53fb81882"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.75.1/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e9217a3fe83cb949bbd6049d6c798c34c23a7c05c9809151466de42923176edf"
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
