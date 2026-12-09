class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.63.3/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "9391925719994788e75f79d0112672c8639f86640ff656c908473a192d5f0b95"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.63.3/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "995d9d60046ecea292e2e6c690373c4330aa645b1b20049c84113cfff510a2eb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.63.3/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6b335f786c3338fe438355777e52291f43530dc757370031be652ce73e6af0b0"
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
