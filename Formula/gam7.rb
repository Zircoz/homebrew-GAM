class Gam7 < Formula
  desc "Command line management for Google Workspace"
  homepage "https://github.com/GAM-team/GAM"
  version "7.56.03"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/GAM-team/GAM/releases/download/v7.56.03/gam-7.56.03-macos27.0-arm64.tar.xz"
      sha256 "0f275aadceb558774db1c6dc1c86afa1ded06e9b662d74a41efe5ba4d155c1e6"
    else
      url "https://github.com/GAM-team/GAM/releases/download/v7.56.03/gam-7.56.03-macos26.7-x86_64.tar.xz"
      sha256 "eafa907acccd6093f9af220d56e3d3153185040ac83f15a39eb1925bd729f520"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/GAM-team/GAM/releases/download/v7.56.03/gam-7.56.03-linux-arm64-legacy.tar.xz"
      sha256 "6d596e2f239d87fc7807c929402464aa37ea168c02db7d2cc390a1ec6b9b091d"
    else
      url "https://github.com/GAM-team/GAM/releases/download/v7.56.03/gam-7.56.03-linux-x86_64-legacy.tar.xz"
      sha256 "846efbeba7d0d622aebf7c585e1b913245432911de2f2cb10a4e743d0c08053f"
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
