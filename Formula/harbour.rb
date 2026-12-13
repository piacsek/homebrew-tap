class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.67.4/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "537dcdbd01ceeb35601f138f3b983f31b198b0d03513ad7b62a497eda3ef9c5d"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.67.4/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "84b95f5fb53f9a4d52b24d501367b0e7a4ee7f3118f221715f92566f8142608f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.67.4/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ff65d0e2e0cc7909f3aba88188d4f0b8712d847322724b5d62741c742401ea70"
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
