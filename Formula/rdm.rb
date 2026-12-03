class Rdm < Formula
  desc "Agent-first Redmine CLI with markdown-optimized output"
  homepage "https://github.com/whizystems/redmine-cli"
  version "0.2.15"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/whizystems/redmine-cli/releases/download/v0.2.15/rdm-aarch64-apple-darwin.tar.gz"
      sha256 "46b0819809161e47580adfdb9e28df69148a59dab71b0d18eda11e84fdd38e9f"
    else
      url "https://github.com/whizystems/redmine-cli/releases/download/v0.2.15/rdm-x86_64-apple-darwin.tar.gz"
      sha256 "0c88bc90b332287d6d3f69baa967f960480157d0e075ebc1b0f279abf9c8fd37"
    end
  end

  on_linux do
    url "https://github.com/whizystems/redmine-cli/releases/download/v0.2.15/rdm-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "20ae38734114c936c9364e1e6844af05ea2f9ca0776cde6275f1f3bc91cea928"
  end

  def install
    bin.install "rdm"
  end

  test do
    system "#{bin}/rdm", "--version"
  end
end
