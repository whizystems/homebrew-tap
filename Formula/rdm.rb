class Rdm < Formula
  desc "Agent-first Redmine CLI with markdown-optimized output"
  homepage "https://github.com/whizystems/redmine-cli"
  version "0.2.13"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/whizystems/redmine-cli/releases/download/v0.2.13/rdm-aarch64-apple-darwin.tar.gz"
      sha256 "09e49fa8839e31e49d651ac0406ca071e6722b9a6d34668ceb558f341ead1d91"
    else
      url "https://github.com/whizystems/redmine-cli/releases/download/v0.2.13/rdm-x86_64-apple-darwin.tar.gz"
      sha256 "73819c585a7a1ff628e50a11d5ba817c0db50514b8670664e81b4e05df9c9ff7"
    end
  end

  on_linux do
    url "https://github.com/whizystems/redmine-cli/releases/download/v0.2.13/rdm-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "076a8451101d8f5ade716e67ade2ce7d9df92d2b36db84f291551f68fc0f3f49"
  end

  def install
    bin.install "rdm"
  end

  test do
    system "#{bin}/rdm", "--version"
  end
end
