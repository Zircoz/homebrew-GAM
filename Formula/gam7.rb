class Gam7 < Formula
  desc "Command line management for Google Workspace"
  homepage "https://github.com/GAM-team/GAM"
  version "7.56.04"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/GAM-team/GAM/releases/download/v7.56.04/gam-7.56.04-macos27.0-arm64.tar.xz"
      sha256 "a146bd5a78502cb9193bd25d846d19e983d088362c44fca7c5f396105cd31689"
    else
      url "https://github.com/GAM-team/GAM/releases/download/v7.56.04/gam-7.56.04-macos26.7-x86_64.tar.xz"
      sha256 "5ad3f4d9a3b5bfc09991c0b6bd1dd77c062c5e1fc7b0da102e1f702bbf0a5a12"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/GAM-team/GAM/releases/download/v7.56.04/gam-7.56.04-linux-arm64-legacy.tar.xz"
      sha256 "a1700a904e9122a92cbee917074895d78c9a4dcf5c5f72524de6c4449326eaf2"
    else
      url "https://github.com/GAM-team/GAM/releases/download/v7.56.04/gam-7.56.04-linux-x86_64-legacy.tar.xz"
      sha256 "8f68ee6f5bd67ec37d1890902fa301f5040891feadea196d3210a43fb9dabd30"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"gam"
  end

  test do
    system bin/"gam", "version"
  end
end
