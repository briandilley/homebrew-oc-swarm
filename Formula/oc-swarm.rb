# ./update writes this file. Change it there.
class OcSwarm < Formula
  desc "Install, update and look after an OpenCode Swarm server and its hosts"
  homepage "https://ocswarm.com/"
  version "0.1.0-beta.23"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/briandilley/oc-swarm/releases/download/v0.1.0-beta.23/oc-swarm-macos-arm64.tar.gz"
      sha256 "61dbb212971e563ac956c16e753e5d685c388d526ac90039786bff9818e21171"
    end
    on_intel do
      url "https://github.com/briandilley/oc-swarm/releases/download/v0.1.0-beta.23/oc-swarm-macos-amd64.tar.gz"
      sha256 "3b755dd9930abf1cf923b1fe1d015eb95a0fb243fd7d8f030ad577c8ee4651f6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/briandilley/oc-swarm/releases/download/v0.1.0-beta.23/oc-swarm-linux-arm64.tar.gz"
      sha256 "d1dae75cc12896ed2ab03c82c94bd7f746757ce1416009514f7e7e9907738297"
    end
    on_intel do
      url "https://github.com/briandilley/oc-swarm/releases/download/v0.1.0-beta.23/oc-swarm-linux-amd64.tar.gz"
      sha256 "7176e4653764d1097c66053cfb014a07270e43c58f13f20fcd2f6eeb385643a2"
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
