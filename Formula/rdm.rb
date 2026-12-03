class Rdm < Formula
  desc "Agent-first Redmine CLI with markdown-optimized output"
  homepage "https://github.com/whizystems/redmine-cli"
  version "0.2.17"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/whizystems/redmine-cli/releases/download/v0.2.17/rdm-aarch64-apple-darwin.tar.gz"
      sha256 "132e13a602f69651b6be5acebba314e87b23a24e9a013173c6aaf443d5d66ccd"
    else
      url "https://github.com/whizystems/redmine-cli/releases/download/v0.2.17/rdm-x86_64-apple-darwin.tar.gz"
      sha256 "d700ad5177de9c127f7e26153d6cb0b4a766f14263a8df0576f685370b721db3"
    end
  end

  on_linux do
    url "https://github.com/whizystems/redmine-cli/releases/download/v0.2.17/rdm-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "25a40746ab34854497e7953b88a6c0127dee147c58bf4e920172ae0ba311ff75"
  end

  def install
    bin.install "rdm"
  end

  test do
    system "#{bin}/rdm", "--version"
  end
end
