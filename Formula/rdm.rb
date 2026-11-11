class Rdm < Formula
  desc "Agent-first Redmine CLI with markdown-optimized output"
  homepage "https://github.com/whizystems/redmine-cli"
  version "0.2.11"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/whizystems/redmine-cli/releases/download/v0.2.11/rdm-aarch64-apple-darwin.tar.gz"
      sha256 "1f4418c249628d6a0a67e00b27c9c3f090348625524b19d35d4f6d61da4e2a5d"
    else
      url "https://github.com/whizystems/redmine-cli/releases/download/v0.2.11/rdm-x86_64-apple-darwin.tar.gz"
      sha256 "cc9ecb10243d8cad381d1e752af602c3d3cb8864f0a7f971b9acadf7ed58e6da"
    end
  end

  on_linux do
    url "https://github.com/whizystems/redmine-cli/releases/download/v0.2.11/rdm-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "b8c7fe156acb3da3ff89f717ebb36daffb03c3e7eb0c00e8a0c5a146ff6bd7e0"
  end

  def install
    bin.install "rdm"
  end

  test do
    system "#{bin}/rdm", "--version"
  end
end
