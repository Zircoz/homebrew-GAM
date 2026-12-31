class Gam7 < Formula
  desc "Command line management for Google Workspace"
  homepage "https://github.com/GAM-team/GAM"
  version "7.58.00"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/GAM-team/GAM/releases/download/v7.58.00/gam-7.58.00-macos27.0-arm64.tar.xz"
      sha256 "0dde938fc225f2ceca7f457db43868e163fa0fce6dec8b45c2d81ba09412f9bf"
    else
      url "https://github.com/GAM-team/GAM/releases/download/v7.58.00/gam-7.58.00-macos26.7-x86_64.tar.xz"
      sha256 "44860e4e52af5d17f72b31f2ba16a649d2ded6fcd89a9b01da6a69c6629ba30d"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/GAM-team/GAM/releases/download/v7.58.00/gam-7.58.00-linux-arm64-legacy.tar.xz"
      sha256 "cf9dc96307a38145c69b11636bd1d0239c0863cb1cee2120436ea5418ed7b9d4"
    else
      url "https://github.com/GAM-team/GAM/releases/download/v7.58.00/gam-7.58.00-linux-x86_64-legacy.tar.xz"
      sha256 "67448a76eae4186c84f1e333b0425de1feaee73b0921f74ae4d37fe66fb2acd1"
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
