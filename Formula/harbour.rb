class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.66.2/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "c1d602ebad532bc7b2123b823cf788aa837ba1c5b6a7911dd9d161293be2220e"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.66.2/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "9ffbb4da722a1f2e1cb798952c9a75e8d1d8c7e66f9bb479292a4cfeeab7ce89"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.66.2/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bfaccaa0c415c41990db4f0c6b92e3a7f49969c38fd2b26478c486c54c00233d"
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
