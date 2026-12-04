class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.61.0/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "d1641c4a9d55853a6b21a37244f4d2b7c52933137a230383f04a8ce20d75bc3b"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.61.0/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "700cc209fac9034109a5ceec52a21afac2ae8142547724192ad5ed4ef8c5b7ff"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.61.0/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b80d6272635c4e7ef24906120e53988a3acd0072c420008d7b62853592c9c707"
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
