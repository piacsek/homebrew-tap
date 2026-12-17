class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.63.0/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "2958d9d9cb906030e38a87487596ef9345ea878a40ff0f20a7b9970c27faea00"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.63.0/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "04f70f5536c40a73b6182bf541f68e9aa62be25fc4049d6a64fb52ca47dd2886"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.63.0/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c2056b9cf8debbb79c5db93422df16d8a01b278c8b24a3a721df1b1d2f78c8d8"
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
