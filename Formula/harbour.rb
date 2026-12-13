class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.68.1/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "b5f01ab6f95d76f2b8e8f60ce3d4da4e5e8be2da953b2fc94db54e176691303d"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.68.1/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "de88f98c666a0da45778a14ce5e6f3b5fd846cadaebd934abda5acd23747f01b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.68.1/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "03cc85db78a704e201cb7c5544724c6f0ef6f4eb3feabea147010a2ca0c75518"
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
