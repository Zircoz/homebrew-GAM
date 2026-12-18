class Gam7 < Formula
  desc "Command line management for Google Workspace"
  homepage "https://github.com/GAM-team/GAM"
  version "7.57.00"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/GAM-team/GAM/releases/download/v7.57.00/gam-7.57.00-macos27.0-arm64.tar.xz"
      sha256 "d336c6704ba09a79cb2565adcd39af09f33a6926504442b459139bab808f0204"
    else
      url "https://github.com/GAM-team/GAM/releases/download/v7.57.00/gam-7.57.00-macos26.7-x86_64.tar.xz"
      sha256 "2873aa06f570cfb91fbe7bfc35e6674940637ee537dd4b915ec7c435072780d8"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/GAM-team/GAM/releases/download/v7.57.00/gam-7.57.00-linux-arm64-legacy.tar.xz"
      sha256 "28a64d6eafa33d086940d1f6bc9f9cd6cb2eaf40d03524de1d938c6319a49b99"
    else
      url "https://github.com/GAM-team/GAM/releases/download/v7.57.00/gam-7.57.00-linux-x86_64-legacy.tar.xz"
      sha256 "f849f4326c0fadde4676a1163b9f7ce72ff35e2ee69668fc6199b7d25f5e11bd"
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
