class Fullfetch < Formula
  desc "A CLI tool to fetch and display system information written in Go"
  homepage "https://github.com/Buct0r/fullfetch"
  license "MIT"
  
  version "v3.2.3"

  on_macos do
    on_arm do
      url "https://github.com/Buct0r/fullfetch/releases/download/v3.2.3/fullfetch_Darwin_arm64.tar.gz"
      sha256 "ad14f929310c08e5e259cbbe82a7523a9a624e581485ac77320b7d9ded74655f"
    end

    on_intel do
      url "https://github.com/Buct0r/fullfetch/releases/download/v3.2.3/fullfetch_Darwin_x86_64.tar.gz"
      sha256 "ab92be3b298acdedd7b0256e756b2baf4bf0a4aeb4980e8193eab72ca287f9b3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Buct0r/fullfetch/releases/download/v3.2.3/fullfetch_Linux_arm64.tar.gz"
      sha256 "4286237b44c7b080c3caf78faf9fb506f4e4e1a7201679a190e37dd663fa8e6f"
    end
    on_intel do
      url "https://github.com/Buct0r/fullfetch/releases/download/v3.2.3/fullfetch_Linux_x86_64.tar.gz"
      sha256 "33c9bb82b745de7d3907df98ea41d1303ac5c55948aefafde3640c9639e69de9"
    end
  end


  def install
    bin.install "fullfetch"
  end

  test do
    system "#{bin}/fullfetch", "--version"
  end
end
