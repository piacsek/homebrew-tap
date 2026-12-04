class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.53.2/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "0aa90a8df82c3a198a9c3d111ad715afac1e9a264517973c76d6517067108699"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.53.2/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "fc8c30ba7b95da4f0c3daa43eb08a3a86c304b6501f684c468c78860bf156964"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.53.2/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f259b9ad180376292cf51e047e349f534837a165208a4bfe96f500873eeda6b9"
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
