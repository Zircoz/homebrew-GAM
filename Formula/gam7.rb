class Gam7 < Formula
  desc "Command line management for Google Workspace"
  homepage "https://github.com/GAM-team/GAM"
  version "7.53.03"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/GAM-team/GAM/releases/download/v7.53.03/gam-7.53.03-macos27.0-arm64.tar.xz"
      sha256 "898793bf0c41148d45c4dd7f0e1c2d99d6494e88463d6b1ba91c159d7d93d1ee"
    else
      url "https://github.com/GAM-team/GAM/releases/download/v7.53.03/gam-7.53.03-macos26.6-x86_64.tar.xz"
      sha256 "37b576971f35b7d45a5c7236602d86307b115fe9ec8b5ecbaadd91ad11fc230e"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/GAM-team/GAM/releases/download/v7.53.03/gam-7.53.03-linux-arm64-legacy.tar.xz"
      sha256 "cbef8fe84149f5a6187239f4230cf1f6f9b9cb5485d84190d65b199bbb91e53d"
    else
      url "https://github.com/GAM-team/GAM/releases/download/v7.53.03/gam-7.53.03-linux-x86_64-legacy.tar.xz"
      sha256 "8fea1d3018922d258873b3362ef817e7372ea34676a977bac020565b1e7c0355"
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
