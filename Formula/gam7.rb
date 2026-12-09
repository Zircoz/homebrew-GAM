class Gam7 < Formula
  desc "Command line management for Google Workspace"
  homepage "https://github.com/GAM-team/GAM"
  version "7.56.00"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/GAM-team/GAM/releases/download/v7.56.00/gam-7.56.00-macos27.0-arm64.tar.xz"
      sha256 "a2ec1e74509fe50fe2a0432a6787e5eb9ded141d6d27b889d24648a53c8d0d39"
    else
      url "https://github.com/GAM-team/GAM/releases/download/v7.56.00/gam-7.56.00-macos26.6-x86_64.tar.xz"
      sha256 "dece82609c03325e5387eab4420bb8270e2cddca833b206896609b0b381a5769"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/GAM-team/GAM/releases/download/v7.56.00/gam-7.56.00-linux-arm64-legacy.tar.xz"
      sha256 "a6f65b156f4b098b320223b8065e282b9366f5d8a5a80765f808a6daba2a822c"
    else
      url "https://github.com/GAM-team/GAM/releases/download/v7.56.00/gam-7.56.00-linux-x86_64-legacy.tar.xz"
      sha256 "98d5014e0ea1068a3a7013d943cceeb1ca13b577b5ff1238260fc782f5ef887f"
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
