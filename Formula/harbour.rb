class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.69.0/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "0bebb8f1e947ed1fce94754dd4a8548d94a7824ccbe974f5063aa9e95e618bc0"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.69.0/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "ed2c05ac325c7f442d9e3b09857f83b60ca3552ac0c7d6f664448f2f9bed7eea"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.69.0/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "02374e23e6554b64610c8f187f9e739a18666794738b2adb7565596fbd9988b0"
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
