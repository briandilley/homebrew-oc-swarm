# ./update writes this file. Change it there.
class OcSwarm < Formula
  desc "Install, update and look after an OpenCode Swarm server and its hosts"
  homepage "https://ocswarm.com/"
  version "0.1.0-beta.19"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/briandilley/oc-swarm/releases/download/v0.1.0-beta.19/oc-swarm-macos-arm64.tar.gz"
      sha256 "6c3fc3d7da6026a7604d089903ddc09080d8a5c4ca29e302b60b35dcfc88df95"
    end
    on_intel do
      url "https://github.com/briandilley/oc-swarm/releases/download/v0.1.0-beta.19/oc-swarm-macos-amd64.tar.gz"
      sha256 "f5ff4312d78355e1515fb165922e61993ab1832c50cb824224d9d942e935d38a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/briandilley/oc-swarm/releases/download/v0.1.0-beta.19/oc-swarm-linux-arm64.tar.gz"
      sha256 "30a3492e05e5ef8718e827fc857797126f11cec683378d6fdc0105c4e6880bcf"
    end
    on_intel do
      url "https://github.com/briandilley/oc-swarm/releases/download/v0.1.0-beta.19/oc-swarm-linux-amd64.tar.gz"
      sha256 "14ebd958ee4af17658ec4e3f4516f113631be82e091173c6f20ba33db6146bdf"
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
