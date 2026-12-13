class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.67.1/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "a7eb875717795b401355340454c9579db7885e03a168f5a2d8a417ef250fb4a9"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.67.1/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "88621d9c87a67836f9c7dca6074bcf0bd8b478290a37a447b8d5873d25e4f11c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.67.1/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4d17ad439badb41218a4dfe6339527b7239b937f7a0616aef69c9ae06014260d"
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
