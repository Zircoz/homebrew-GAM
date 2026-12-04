class Gam7 < Formula
  desc "Command line management for Google Workspace"
  homepage "https://github.com/GAM-team/GAM"
  version "7.53.04"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/GAM-team/GAM/releases/download/v7.53.04/gam-7.53.04-macos27.0-arm64.tar.xz"
      sha256 "7b36687c3f9a7bec4212da0e79b61cab802ec141fae59c36642c6e79178774fb"
    else
      url "https://github.com/GAM-team/GAM/releases/download/v7.53.04/gam-7.53.04-macos26.6-x86_64.tar.xz"
      sha256 "abff1ec6ecd8092390e09d5ffa6d524e3324ae8f0ef3df0ec1aedf744fe3d1af"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/GAM-team/GAM/releases/download/v7.53.04/gam-7.53.04-linux-arm64-legacy.tar.xz"
      sha256 "362fbd287d56ff475990283092b4045eef0c6b9887d96675ca90759aec3aa06b"
    else
      url "https://github.com/GAM-team/GAM/releases/download/v7.53.04/gam-7.53.04-linux-x86_64-legacy.tar.xz"
      sha256 "6a2e7e8b3f80428482d8bf5f974e8c3c49a54b13b314a759287fd8cdf2926b4d"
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
