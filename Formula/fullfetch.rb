class Fullfetch < Formula
  desc "A CLI tool to fetch and display system information written in Go"
  homepage "https://github.com/Buct0r/fullfetch"
  license "MIT"
  
  version "v3.2.1"

  on_macos do
    on_arm do
      url "https://github.com/Buct0r/fullfetch/releases/download/v3.2.1/fullfetch_Darwin_arm64.tar.gz"
      sha256 "a66241a5b9569f6348d83c03864e29f23f0312efe21bc04d494bab3233b837bb"
    end

    on_intel do
      url "https://github.com/Buct0r/fullfetch/releases/download/v3.2.1/fullfetch_Darwin_x86_64.tar.gz"
      sha256 "f855219d431da549888dcc30fe41910c9595ca2a0c30bb683de62f3400af8d2a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Buct0r/fullfetch/releases/download/v3.2.1/fullfetch_Linux_arm64.tar.gz"
      sha256 "e6d5bdb44eb4352217734e6f4f10ccb2befec625da0525672c793779ce7f6d5d"
    end
    on_intel do
      url "https://github.com/Buct0r/fullfetch/releases/download/v3.2.1/fullfetch_Linux_x86_64.tar.gz"
      sha256 "d6fd218848225c34814069b012af7cd43c89354ee51ba792dccd239a0e24111b"
    end
  end


  def install
    bin.install "fullfetch"
  end

  test do
    system "#{bin}/fullfetch", "--version"
  end
end
