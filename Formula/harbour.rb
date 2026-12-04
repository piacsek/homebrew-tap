class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.55.0/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "4cc95cd5f7e1c9f3fc8e237a405587ff394ba39e2530126f05662234118b525d"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.55.0/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "2099c92b3bdbdf14cd4250af5cd7a33ad74bbf372dbcacf21a15c8fd3296e59a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.55.0/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5c7f51a6b4ed89eb5c1df01a97611fb45159f874885b387f2fc052e5daeb966e"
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
