class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.63.0/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "fa83fa1a42135ccb777e2a666e48fe40291739fe83bbcdd0225cf18583f861c6"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.63.0/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "218bb3d8165f4ab2baca11a2de59701238817f873582a582053722cc8cb19b59"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.63.0/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "014a7db0cfb97d16dbc30f90cddbeec7481d177d0da7d8205eada2bd547c6836"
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
