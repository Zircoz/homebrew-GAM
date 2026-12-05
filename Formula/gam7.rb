class Gam7 < Formula
  desc "Command line management for Google Workspace"
  homepage "https://github.com/GAM-team/GAM"
  version "7.54.00"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/GAM-team/GAM/releases/download/v7.54.00/gam-7.54.00-macos27.0-arm64.tar.xz"
      sha256 "3b56752c920b49c15dde955e3e8a897a7dd5f7acee6fe08838623b5e47c747c7"
    else
      url "https://github.com/GAM-team/GAM/releases/download/v7.54.00/gam-7.54.00-macos26.6-x86_64.tar.xz"
      sha256 "39c9b324b57261ba244ab2bfceeb7a66a0453a13fcc69938844b1445c93ec13a"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/GAM-team/GAM/releases/download/v7.54.00/gam-7.54.00-linux-arm64-legacy.tar.xz"
      sha256 "f1070c171ce5d12f5abfdc71231858fa80a05a9641b12e126a1d390b630e1df2"
    else
      url "https://github.com/GAM-team/GAM/releases/download/v7.54.00/gam-7.54.00-linux-x86_64-legacy.tar.xz"
      sha256 "789e1465e9d03de7dd78681adac82768d29e382b12ef152b671cf3d067f5a9ee"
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
