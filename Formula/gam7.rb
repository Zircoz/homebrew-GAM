class Gam7 < Formula
  desc "Command line management for Google Workspace"
  homepage "https://github.com/GAM-team/GAM"
  version "7.57.05"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/GAM-team/GAM/releases/download/v7.57.05/gam-7.57.05-macos27.0-arm64.tar.xz"
      sha256 "b1866a8c9222807674dd17f41be6878acea55b9ceb1b4128a9de30535c004903"
    else
      url "https://github.com/GAM-team/GAM/releases/download/v7.57.05/gam-7.57.05-macos26.7-x86_64.tar.xz"
      sha256 "6d84746d64c223807da16574bcc7887cc2ddfe0a7dd2e062b95805ac4abe263c"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/GAM-team/GAM/releases/download/v7.57.05/gam-7.57.05-linux-arm64-legacy.tar.xz"
      sha256 "916e3c75e623aecaa6dcd0d840b3de227ff7a19cee3dd7ab04f9e9684da59ebf"
    else
      url "https://github.com/GAM-team/GAM/releases/download/v7.57.05/gam-7.57.05-linux-x86_64-legacy.tar.xz"
      sha256 "688b9e872f7238595d078e372e85adf1522f3336bb2e0b2716d7be17aa571773"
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
