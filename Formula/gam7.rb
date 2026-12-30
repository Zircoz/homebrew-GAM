class Gam7 < Formula
  desc "Command line management for Google Workspace"
  homepage "https://github.com/GAM-team/GAM"
  version "7.57.06"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/GAM-team/GAM/releases/download/v7.57.06/gam-7.57.06-macos27.0-arm64.tar.xz"
      sha256 "5782537b4dce92e5c1b52cca2eb6afe2ffcc72a6f0c0a7a841854601d159646c"
    else
      url "https://github.com/GAM-team/GAM/releases/download/v7.57.06/gam-7.57.06-macos26.7-x86_64.tar.xz"
      sha256 "c527aa7b1a135ace14494a526079c60da694c0dc1f2866b1631c5561afd372f2"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/GAM-team/GAM/releases/download/v7.57.06/gam-7.57.06-linux-arm64-legacy.tar.xz"
      sha256 "2e3c3dd6493daafd1f0c71a10ccb99089d5de00d7d0b1ae285ea9011921cff1b"
    else
      url "https://github.com/GAM-team/GAM/releases/download/v7.57.06/gam-7.57.06-linux-x86_64-legacy.tar.xz"
      sha256 "37a1d136393d04be3a02f0e0dd64bd0109af82a97470b0a49c89bae5473d39bc"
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
