class Gam7 < Formula
  desc "Command line management for Google Workspace"
  homepage "https://github.com/GAM-team/GAM"
  version "7.53.01"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/GAM-team/GAM/releases/download/v7.53.01/gam-7.53.01-macos27.0-arm64.tar.xz"
      sha256 "dedc9f4f6b7cdb3cc2f07a16bb9c30b5f41e69fb295f97de6ecbb2b7cd7e5e47"
    else
      url "https://github.com/GAM-team/GAM/releases/download/v7.53.01/gam-7.53.01-macos26.6-x86_64.tar.xz"
      sha256 "146192f36df1d8a84948e774528af2778446aedc2cb73e6bd48cfabc9608f991"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/GAM-team/GAM/releases/download/v7.53.01/gam-7.53.01-linux-arm64-legacy.tar.xz"
      sha256 "f02b34efec9d63b5a5b87e4b88e22f3341c3997d1d221642ecf9f0c26969429c"
    else
      url "https://github.com/GAM-team/GAM/releases/download/v7.53.01/gam-7.53.01-linux-x86_64-legacy.tar.xz"
      sha256 "82368c01173f8922e77deac4884d3cca8fb2a224b68e17eb3e9aa815ae2b4358"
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
