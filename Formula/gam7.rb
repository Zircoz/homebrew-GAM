class Gam7 < Formula
  desc "Command line management for Google Workspace"
  homepage "https://github.com/GAM-team/GAM"
  version "7.57.03"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/GAM-team/GAM/releases/download/v7.57.03/gam-7.57.03-macos27.0-arm64.tar.xz"
      sha256 "83b809e3171434730e50d41d9a65f1d7601f224b49252daa676ec23fe28e7420"
    else
      url "https://github.com/GAM-team/GAM/releases/download/v7.57.03/gam-7.57.03-macos26.7-x86_64.tar.xz"
      sha256 "bd4072225904ea918f2e29bb3435e6ebac527b15b9cf90aeaac589982cd6e733"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/GAM-team/GAM/releases/download/v7.57.03/gam-7.57.03-linux-arm64-legacy.tar.xz"
      sha256 "15c8bed0c0ca01afaa58016055c8256746a24098cfb41776cc28cee8c9ec1d32"
    else
      url "https://github.com/GAM-team/GAM/releases/download/v7.57.03/gam-7.57.03-linux-x86_64-legacy.tar.xz"
      sha256 "01d13db510ed3bc1988a0b29bdb6691bc2fe9037570fca11828d3f2561dea2e3"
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
