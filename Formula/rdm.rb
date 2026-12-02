class Rdm < Formula
  desc "Agent-first Redmine CLI with markdown-optimized output"
  homepage "https://github.com/whizystems/redmine-cli"
  version "0.2.14"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/whizystems/redmine-cli/releases/download/v0.2.14/rdm-aarch64-apple-darwin.tar.gz"
      sha256 "94233d45cc382c26b7891ed128fe55fb165bfd9fe987b3c81ce4a3bd6cf213bf"
    else
      url "https://github.com/whizystems/redmine-cli/releases/download/v0.2.14/rdm-x86_64-apple-darwin.tar.gz"
      sha256 "dd70bba337ddee73e4aac82339439f0cdadc7bf0fe2d465e8cc24327637df57c"
    end
  end

  on_linux do
    url "https://github.com/whizystems/redmine-cli/releases/download/v0.2.14/rdm-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "86704c912307f6809267c326bdffb35841cfe6c9a7df2c617953a0619713ba89"
  end

  def install
    bin.install "rdm"
  end

  test do
    system "#{bin}/rdm", "--version"
  end
end
