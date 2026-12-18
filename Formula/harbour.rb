class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.75.6/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "6712a51629e09bbbcaceba777c4ca40b6b64ebca85b0f25d8dc9eb4d91bd39c6"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.75.6/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "1a191c1a9995b46ee2541f37f23d102de7161d3a0db9459796b020a3c7e57dfd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.75.6/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "eaee7d25156e759537433109ce427e8bd2bbd8f57d48ed1fc5082dc79bfb1052"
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
