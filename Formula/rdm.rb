class Rdm < Formula
  desc "Agent-first Redmine CLI with markdown-optimized output"
  homepage "https://github.com/whizystems/redmine-cli"
  version "0.2.16"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/whizystems/redmine-cli/releases/download/v0.2.16/rdm-aarch64-apple-darwin.tar.gz"
      sha256 "f6a26f5aef842ce8c9254f81fd8cdeb31104e0cffbbd81f7ce1cda88eb6bc70c"
    else
      url "https://github.com/whizystems/redmine-cli/releases/download/v0.2.16/rdm-x86_64-apple-darwin.tar.gz"
      sha256 "1ecb9d3a97389268915e4fe642f8238e0c8ed7a63309fe64a521c7651e9b75bc"
    end
  end

  on_linux do
    url "https://github.com/whizystems/redmine-cli/releases/download/v0.2.16/rdm-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "f5ddcb511b11630b63acf3dec4dc1cd19a55862e9dc3822d1103c8910d86566e"
  end

  def install
    bin.install "rdm"
  end

  test do
    system "#{bin}/rdm", "--version"
  end
end
