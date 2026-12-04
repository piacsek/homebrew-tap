class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.54.0/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "f3b77acc7635a61891cb8f01f1fd238d249a702939829a0ea8cd212a03dd583e"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.54.0/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "74775b4380706681ad2c654baa7411015a6be0c76b12a833f645cd157f8f371c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.54.0/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3b4f876926c4ab31aeacc4708f6f6f3800b0cc67c37b93376d9d558371df0284"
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
