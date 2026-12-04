class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.52.0/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "2d6b71b518b7a13210ae10230fe9bb9fdedf53045adb64c5a36a83298871a6bb"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.52.0/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "8b36ac5b633e60c669e00d7e15e8a7536e6fb5b43487a319a0847a9bb9a72500"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.52.0/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5469b7d3f443a836f8fb8ca2d916289ea9da3861c421c6974fa3d11177e0b242"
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
