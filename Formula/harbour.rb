class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.75.3/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "17c729a7830bdd1b466790cf55107d48cbcc34ceece4313dd3396ae86767dd60"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.75.3/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "e488f8c0bc58de2b45c26ed8052d05a8179be20dab4c367840885fc63b2bc872"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.75.3/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fc8dd905e40122e9b3cf8577d1a44edb57894776832858770d6ead4978f3d7b1"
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
