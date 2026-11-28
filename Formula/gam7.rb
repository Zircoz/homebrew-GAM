class Gam7 < Formula
  desc "Command line management for Google Workspace"
  homepage "https://github.com/GAM-team/GAM"
  version "7.53.00"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/GAM-team/GAM/releases/download/v7.53.00/gam-7.53.00-macos27.0-arm64.tar.xz"
      sha256 "f27704a7bb2e790cc40a08f39af61c05477ab8b25e5fcac23a9c0a7f52032902"
    else
      url "https://github.com/GAM-team/GAM/releases/download/v7.53.00/gam-7.53.00-macos26.6-x86_64.tar.xz"
      sha256 "0d3c21008eb15fe98d74e8a57516c71b75fdda18a4ebd7484530b2246700aa21"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/GAM-team/GAM/releases/download/v7.53.00/gam-7.53.00-linux-arm64-legacy.tar.xz"
      sha256 "b3cc0662e16003b59ac7ff39799f4e6412d021eb8df8c518b2a74adb7bdd17c4"
    else
      url "https://github.com/GAM-team/GAM/releases/download/v7.53.00/gam-7.53.00-linux-x86_64-legacy.tar.xz"
      sha256 "ffc2a4f883e924be41a531f0bbcd56c94d77749b19e3dfa78259d7ce0e00c60f"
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
