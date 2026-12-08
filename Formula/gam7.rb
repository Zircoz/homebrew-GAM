class Gam7 < Formula
  desc "Command line management for Google Workspace"
  homepage "https://github.com/GAM-team/GAM"
  version "7.55.00"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/GAM-team/GAM/releases/download/v7.55.00/gam-7.55.00-macos27.0-arm64.tar.xz"
      sha256 "4fec0331972d9adfcda5467a24c5ab3d87214b0cca105bc1bff158b84baa2ef3"
    else
      url "https://github.com/GAM-team/GAM/releases/download/v7.55.00/gam-7.55.00-macos26.6-x86_64.tar.xz"
      sha256 "6e3de21e847fc1fdec6a42f39a3ee78b172fed7a14bc08bc6a4821275c65ceec"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/GAM-team/GAM/releases/download/v7.55.00/gam-7.55.00-linux-arm64-legacy.tar.xz"
      sha256 "e1f193b91be3873378e24ae16674679141ab7284ae8997ef2479c7089f8f626d"
    else
      url "https://github.com/GAM-team/GAM/releases/download/v7.55.00/gam-7.55.00-linux-x86_64-legacy.tar.xz"
      sha256 "79d4edae121dd513dc03ad6d9b5944e1c31f3e1b400c94fc7ac4629a24ac460b"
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
