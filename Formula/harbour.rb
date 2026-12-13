class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.74.0/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "f246d48438a1358511e4f79f24b095141f171c169fd492771e1168b2e4456297"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.74.0/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "d9c709a4bb403ede4843382589689163afa824badba9edbdeb83f087f93c127a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.74.0/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1bd75fe34dd9b55677b9abb07ac9f76a519c7ef525d898fe67273f8eddb9f851"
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
