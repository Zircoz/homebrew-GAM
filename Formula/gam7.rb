class Gam7 < Formula
  desc "Command line management for Google Workspace"
  homepage "https://github.com/GAM-team/GAM"
  version "7.57.01"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/GAM-team/GAM/releases/download/v7.57.01/gam-7.57.01-macos27.0-arm64.tar.xz"
      sha256 "ec38f6b0f12ecb74daad7e0bbda301304e21f8edb3bcd6a6ec5e6ab1681ae0bd"
    else
      url "https://github.com/GAM-team/GAM/releases/download/v7.57.01/gam-7.57.01-macos26.7-x86_64.tar.xz"
      sha256 "6aed9143aba346b141c9d74b385dca64d966bac7e52aea262be7c618f0a4a9cf"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/GAM-team/GAM/releases/download/v7.57.01/gam-7.57.01-linux-arm64-legacy.tar.xz"
      sha256 "26ba4e0317ff617ef22f10f299b04de6f5d7188bc882bf0d489ba6307af0e6a0"
    else
      url "https://github.com/GAM-team/GAM/releases/download/v7.57.01/gam-7.57.01-linux-x86_64-legacy.tar.xz"
      sha256 "7b168b9af514cb333a47f49cd3711656c39dacb0dbc3b0d22995adde1094880a"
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
