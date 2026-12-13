class Conveyor < Formula
  desc "TUI for the path of a change: pull requests, merge queue, main builds, deployed"
  homepage "https://github.com/piacsek/conveyor"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/piacsek/conveyor/releases/download/v0.54.7/conveyor-aarch64-apple-darwin.tar.gz"
      sha256 "7e81f3a88eefbe6c5e07d8db78040af8240b95b37731303b0edf0cc4161c394a"
    end
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.54.7/conveyor-x86_64-apple-darwin.tar.gz"
      sha256 "a32f7152b37726c0056d683dc0b805be68bd09dba87ae6764e605370f8d6eb63"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/piacsek/conveyor/releases/download/v0.54.7/conveyor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "11402a7de02ddab0ca95c81f11a90795a5e3af0c9b1bac577c7dcbb7708576f4"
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
