class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.60.0/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "14c4165feef6876e0824f5aecf1d061cf449049a4857dc6de765a63cf8ebfb6f"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.60.0/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "7ef572db3822ce82579d423dfc2de9c36b1ea63befa289296cab2e983a18954d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.60.0/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d88b16db5fc66d575135baaeac2f2f7176a2a58ea6b5b2a3462eaa91717a0640"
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
