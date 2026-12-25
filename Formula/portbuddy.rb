class Portbuddy < Formula
  desc "Tool to share a port opened on the local host to the public network"
  homepage "https://portbuddy.dev"

  release_url = "https://github.com/amak-tech/port-buddy/releases/download/1.0.20"

  if OS.mac?
    if Hardware::CPU.intel?
      url "#{release_url}/portbuddy-macos-x64"
      sha256 "d8ded300f0a6233dc8bb375446ddfcf96b377d03c740af18d4c8405e35507f39"
    elsif Hardware::CPU.arm?
      url "#{release_url}/portbuddy-macos-arm64"
      sha256 "7a952e684558e2faece40fc79f2c64b59741763d6094fca2899684ce54c40949"
    end
  elsif OS.linux?
    if Hardware::CPU.intel?
      url "#{release_url}/portbuddy-linux-x64"
      sha256 "41db5d42d0360fcad9a275ceb5b59b2215cbe51726b2b8b884930c1004d628af"
    elsif Hardware::CPU.arm?
      url "#{release_url}/portbuddy-linux-arm64"
      sha256 "330dc9092a5c8a1dd0a9fb6b3d30c2feb27e09f36645396d119bf2baf937e171"
    end
  end

  def install
    if OS.mac?
      if Hardware::CPU.intel?
        binary_name = "portbuddy-macos-x64"
      elsif Hardware::CPU.arm?
        binary_name = "portbuddy-macos-arm64"
      end
    elsif OS.linux?
      if Hardware::CPU.intel?
        binary_name = "portbuddy-linux-x64"
      elsif Hardware::CPU.arm?
        binary_name = "portbuddy-linux-arm64"
      end
    end

    bin.install binary_name => "portbuddy"
  end

  test do
    system bin/"portbuddy", "--help"
  end
end
