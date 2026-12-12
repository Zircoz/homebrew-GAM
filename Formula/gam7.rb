class Gam7 < Formula
  desc "Command line management for Google Workspace"
  homepage "https://github.com/GAM-team/GAM"
  version "7.56.02"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/GAM-team/GAM/releases/download/v7.56.02/gam-7.56.02-macos27.0-arm64.tar.xz"
      sha256 "682064ef6516476fbdabb987daeafc637f110feb33f806405886ad7878176772"
    else
      url "https://github.com/GAM-team/GAM/releases/download/v7.56.02/gam-7.56.02-macos26.7-x86_64.tar.xz"
      sha256 "285a9bf9a696a077528cabf606ab3c60a8157573fdf7b66e71dcda24180dfea0"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/GAM-team/GAM/releases/download/v7.56.02/gam-7.56.02-linux-arm64-legacy.tar.xz"
      sha256 "e527778ccdde9827a42bf9a51aa97f096752f378de7c601df9b87191869b0571"
    else
      url "https://github.com/GAM-team/GAM/releases/download/v7.56.02/gam-7.56.02-linux-x86_64-legacy.tar.xz"
      sha256 "469e19b47065981528c9575074228552e329f930655a4d140a9657bd5b0fe64e"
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
