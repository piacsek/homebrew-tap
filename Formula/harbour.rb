class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.63.4/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "c2ca9e652881bf440543a8a46135519ba5f937c1120c9f64f837700f3d1adcc7"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.63.4/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "c01ffdcd477ac04b9265a452dfac13c6e4e2894575166836bbf3e8c1b6f7e16f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.63.4/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e97b2fd59aff02b4452bed06a79df5ea68820700949b19a8fb5e13226dc8b702"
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
