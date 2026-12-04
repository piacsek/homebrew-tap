class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.51.0/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "7a89156721342310ad7905c5da6d4ca30e312eb82bd870bd0f8471fd0a8d895c"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.51.0/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "b207f77818da2491b42e9bf48f683150ee8d11f992c36c8b226519e978b1aefe"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.51.0/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7d89e6b064b7db5d1f8c3782e54a3e5359f03f470b4ffeb8ef67502205e8cead"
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
