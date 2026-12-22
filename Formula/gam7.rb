class Gam7 < Formula
  desc "Command line management for Google Workspace"
  homepage "https://github.com/GAM-team/GAM"
  version "7.57.02"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/GAM-team/GAM/releases/download/v7.57.02/gam-7.57.02-macos27.0-arm64.tar.xz"
      sha256 "9a177a8566ab185418fd0da4a897cc9938bf995e46e1f2301547f7f09f86aec5"
    else
      url "https://github.com/GAM-team/GAM/releases/download/v7.57.02/gam-7.57.02-macos26.7-x86_64.tar.xz"
      sha256 "f97f954043f69176367141ebf2c12b1c04ee842e950b5d6c1b113c33cfacfd1f"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/GAM-team/GAM/releases/download/v7.57.02/gam-7.57.02-linux-arm64-legacy.tar.xz"
      sha256 "7f29c4c0f2da990e571b6b74d4d8c10bec97f5ac5569970190ffc42e983038e0"
    else
      url "https://github.com/GAM-team/GAM/releases/download/v7.57.02/gam-7.57.02-linux-x86_64-legacy.tar.xz"
      sha256 "222412a5f9d6fed2880d916cdeb5d6ea2fc21ee8d526aa485132eafbba40373e"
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
