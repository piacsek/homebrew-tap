class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.58.1/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "d21271e603921eb6416ebb8f1b4de93713f33f2969102e082d841e47315e1934"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.58.1/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "8e3291e55069c2901e6152bed72be3df4af3e9ffa7717adfa03549df3fd70da0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.58.1/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7fb5208d94f27966df5291e6211cbb9f6343d43b3eb18843f4ac7c9f5110bf82"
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
