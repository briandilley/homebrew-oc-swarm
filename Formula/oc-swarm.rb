# ./update writes this file. Change it there.
class OcSwarm < Formula
  desc "Install, update and look after an OpenCode Swarm server and its hosts"
  homepage "https://ocswarm.com/"
  version "0.1.0-beta.15"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/briandilley/oc-swarm/releases/download/v0.1.0-beta.15/oc-swarm-macos-arm64.tar.gz"
      sha256 "f2ce732dfdd6947fde269ab1e0c8bbaf7da366ae121da7b9682f4ed92fcc076c"
    end
    on_intel do
      url "https://github.com/briandilley/oc-swarm/releases/download/v0.1.0-beta.15/oc-swarm-macos-amd64.tar.gz"
      sha256 "992d048cf780a668f9a4f1a0b295cc97fb9a9c6c8fab16b85a6fd1ec18b0c973"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/briandilley/oc-swarm/releases/download/v0.1.0-beta.15/oc-swarm-linux-arm64.tar.gz"
      sha256 "de3b2ef5eddf5e14e58d9649045ba668b7851ba4ac1d0c18d12284d634d2cc11"
    end
    on_intel do
      url "https://github.com/briandilley/oc-swarm/releases/download/v0.1.0-beta.15/oc-swarm-linux-amd64.tar.gz"
      sha256 "1ad1964875b772de94d779eafd4d135072a7b84ac4521a503ee9bb7ff5e6990a"
    end
  end

  def install
    bin.install "oc-swarm"
    prefix.install "licenses.txt"
  end

  def caveats
    <<~EOS
      To start a server on this computer:
        oc-swarm server
      To update it later, together with this program:
        brew update && brew upgrade oc-swarm && oc-swarm update
    EOS
  end

  test do
    assert_equal "oc-swarm #{version}", shell_output("#{bin}/oc-swarm --version").strip
  end
end
