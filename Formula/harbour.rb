class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.61.1/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "038eb9e82bd84873620ae38da4af0d9da566cc043f9275134c266cfba8035bb1"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.61.1/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "c8b84c7ea4bd607dbac7b756bf4c773b0ad720e75d58d3be4dc46de0120c3a3a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.61.1/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "916de87e2b86692c317a4ded6125666737a60b5308fa8cde8227058b0bcdefa3"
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
