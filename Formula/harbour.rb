class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.67.2/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "9da51de3e4f38bbb1f6bc99ff1ec182e7081209d96294f6e867f96a415a64e29"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.67.2/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "e6e63328b86ab94bb0b61a04fd007e4ac43d9d4e46ed52a456a4619db6c86678"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.67.2/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0e4a966fcef5e3d39c7b6fb3d81be5c5db8e180f1c0d3bd0e7540838dd0f4c50"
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
