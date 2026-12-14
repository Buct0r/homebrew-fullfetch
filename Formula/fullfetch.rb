class Fullfetch < Formula
  desc "A CLI tool to fetch and display system information written in Go"
  homepage "https://github.com/Buct0r/fullfetch"
  license "MIT"
  
  version "v3.2.2"

  on_macos do
    on_arm do
      url "https://github.com/Buct0r/fullfetch/releases/download/v3.2.2/fullfetch_Darwin_arm64.tar.gz"
      sha256 "becdfa5838a50fbae29ed4e8f2e994c5f4015ef3b00fadd9b4db2011c920a90b"
    end

    on_intel do
      url "https://github.com/Buct0r/fullfetch/releases/download/v3.2.2/fullfetch_Darwin_x86_64.tar.gz"
      sha256 "3878ff7cb8f38b6c3cfce270e8122353554672567fce3946ca1f761b3e34cc95"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Buct0r/fullfetch/releases/download/v3.2.2/fullfetch_Linux_arm64.tar.gz"
      sha256 "60a175ab138e68c9092fe292d9ece9f7e9443b97269f3a59fda0d2a50e5633d2"
    end
    on_intel do
      url "https://github.com/Buct0r/fullfetch/releases/download/v3.2.2/fullfetch_Linux_x86_64.tar.gz"
      sha256 "54e53c9d5bf6a8943db0de383c3d1c56bc5a8128e84370c8f5e3976c7f85b51a"
    end
  end


  def install
    bin.install "fullfetch"
  end

  test do
    system "#{bin}/fullfetch", "--version"
  end
end
