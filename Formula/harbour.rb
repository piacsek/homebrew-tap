class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.66.0/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "17a7f600451fd343d7f4c84d6290521ee1c07a28e58e762a597754e2a266ae99"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.66.0/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "91ac3cad77671512d9f9d583edf94474b7d6002a4ac4ee4623ac3c4413e5a6e0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.66.0/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "77b03b0cc6c0161a3b502acd99f4af36db1e09575f75da5681d7eb3fe6a3f367"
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
