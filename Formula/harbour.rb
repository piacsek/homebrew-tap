class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.62.0/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "8e74dd69f98c32d72c653969fc73623c3d144aa53f4267971fcde8ad5b7e9946"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.62.0/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "7c3acf96199834b7f5e3e1ca10f1b65dc4947469c98fd0e39ca3107c3cbbd17b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.62.0/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4bb8029f488c6eef9927e6f9557a5bfaae471635f25b90b613fa695df1763cc0"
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
