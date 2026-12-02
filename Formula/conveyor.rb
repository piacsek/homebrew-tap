class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.42.0/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "c49cfc8054970cc8584f522f7281cd701da6ebc9e6149a1d4246bb0ec75a7aff"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.42.0/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "4c9545ee23b459dcaca74110dd7babf4d0cbcc6246742f648245db390d72ea5f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.42.0/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e9a2a05b8989eb06cf69072a516fbe96c9d2e1ed6bf72f9f3499f1fb6a575f98"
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
