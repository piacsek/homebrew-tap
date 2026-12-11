class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.65.2/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "8fa74d6c3eacae3c73ea5334e686e251e98ff26cb24b30c55245c9eca286531a"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.65.2/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "d61b2320db4cb07708de476d9cec3bcc35d0ef05bc5accdaec3b62086e9f3e88"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.65.2/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e50bd79b61edfbb06c8d5c4f16a5c94cbbee138b50c2b7ab0defacca067c36ae"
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
