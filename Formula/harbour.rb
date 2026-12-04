class Harbour < Formula
  desc "Harbour: where shipping begins"
  homepage "https://github.com/piacsek/harbour"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/harbour/releases/download/v0.56.0/harbour-aarch64-apple-darwin.tar.gz"
      sha256 "7bee7cb5c492fc3c39df96f743e544a734eea04ef7bec5ae074f48f93ee5122f"
    end
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.56.0/harbour-x86_64-apple-darwin.tar.gz"
      sha256 "e814bd2a4600ce26ee978053bd93fe246e6ce97ee3ff7b18feb4ce7359faa9e8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/harbour/releases/download/v0.56.0/harbour-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7510ef49ad61b01d806dcdad4746bdf1e494ea2b9e33673e1188d1e5d51d1839"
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
