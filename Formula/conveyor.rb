class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.46.1/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "22405b840fa59bf4a7bdf6d9191081629fdbe6b8fd561e02ec6b3403cb8a51a3"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.46.1/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "ede37ace2da231e96c6fece7aaaa4af30b0fab1219aad59453206fa45b5290c7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.46.1/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d49efc052b13582d6a2794d43bfbeaeb88875251c4cd86845af02103a2c2f9a7"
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
