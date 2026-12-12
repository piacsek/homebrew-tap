class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.54.5/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "ca90ad6706e3e34b7ce777b79961af8cceceb717978c7b5f768fa56ec2e2d65a"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.54.5/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "812210e49f936ee4cdf49078ca53663ec2c39a21940cd41fbdb037025f6b8e27"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.54.5/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "16873dd285d0416de61bb50914dc127208523476e7e3ad5df2009ce3d6a6ad54"
    end
  end

  def install
    bin.install "conveyor"
  end

  test do
    assert_match "usage", shell_output("#{bin}/conveyor bogus 2>&1", 1)
    assert_match "[prs]", shell_output("#{bin}/conveyor config")
  end
end
