class Rdm < Formula
  desc "Agent-first Redmine CLI with markdown-optimized output"
  homepage "https://github.com/whizystems/redmine-cli"
  version "0.2.12"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/whizystems/redmine-cli/releases/download/v0.2.12/rdm-aarch64-apple-darwin.tar.gz"
      sha256 "a01e8dd8f0856e91057da887e32e28bcc35571839bbf64529c9ff6ad166e94ad"
    else
      url "https://github.com/whizystems/redmine-cli/releases/download/v0.2.12/rdm-x86_64-apple-darwin.tar.gz"
      sha256 "9297825fc0caae6363ddd688ed64eae42079eceadfc98a4dd53834e8b5db59e0"
    end
  end

  on_linux do
    url "https://github.com/whizystems/redmine-cli/releases/download/v0.2.12/rdm-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "0bc7e48f1629acb3c3aad0ffca620d1d21c1eb63a41ba8a84e6daa46b6373f1b"
  end

  def install
    bin.install "rdm"
  end

  test do
    system "#{bin}/rdm", "--version"
  end
end
