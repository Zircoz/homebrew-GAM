class Gam7 < Formula
  desc "Command line management for Google Workspace"
  homepage "https://github.com/GAM-team/GAM"
  version "7.57.04"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/GAM-team/GAM/releases/download/v7.57.04/gam-7.57.04-macos27.0-arm64.tar.xz"
      sha256 "8b9b08365f1cba056201a502619e178fbece2a32cd794933161423b5a66b6893"
    else
      url "https://github.com/GAM-team/GAM/releases/download/v7.57.04/gam-7.57.04-macos26.7-x86_64.tar.xz"
      sha256 "7bf7e5c060bab053410cf1735a9a1434f01a518f50054f99328dde3b4d0752a7"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/GAM-team/GAM/releases/download/v7.57.04/gam-7.57.04-linux-arm64-legacy.tar.xz"
      sha256 "350223bdf5863aafae501fa745ffad6f5b95435c00faffcd5abd89933ea228a4"
    else
      url "https://github.com/GAM-team/GAM/releases/download/v7.57.04/gam-7.57.04-linux-x86_64-legacy.tar.xz"
      sha256 "8c337e46abacc4c586ad3df3caab6ab2e17bc0e943b18357f4440676a850acbf"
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
