class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.76.0/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "0d5b456afdba79de0865454b2ea1bbdc661d9e744d57949126a33700d26e7005"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.76.0/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "19994a1883650a5475c2cedb8c135adcec487a9557089fed482113781d93ae26"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.76.0/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "aecf613cf96e877e3eb3ead40a6e868012152e718a01e1d3d0233d5c26dd5a8d"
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
