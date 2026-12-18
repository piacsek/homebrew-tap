class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.75.5/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "11483ea3247fa382fcc2d38dbdaa259ca46486b08bd807c853e0e824bd89741a"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.75.5/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "702ea6185fad166b824054080912c2c42d88101ce04c3ecd32d258671f39becb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.75.5/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "76f899aee87c5035173b2d7b6424cf6d9d2041640bf39cb46fcdb42af531ea36"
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
