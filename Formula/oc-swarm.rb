# ./update writes this file. Change it there.
class OcSwarm < Formula
  desc "Install, update and look after an OpenCode Swarm server and its hosts"
  homepage "https://ocswarm.com/"
  version "0.1.0-beta.21"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/briandilley/oc-swarm/releases/download/v0.1.0-beta.21/oc-swarm-macos-arm64.tar.gz"
      sha256 "74e6c646b212ffdbcc141183e1302ab6f6d222b0f7627fbab8bfb09ea6b27bfe"
    end
    on_intel do
      url "https://github.com/briandilley/oc-swarm/releases/download/v0.1.0-beta.21/oc-swarm-macos-amd64.tar.gz"
      sha256 "0591957586492f8b4c723edc149862d5eb5a6e0fef710b7d4107b6d2917ad0b1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/briandilley/oc-swarm/releases/download/v0.1.0-beta.21/oc-swarm-linux-arm64.tar.gz"
      sha256 "6ab47ccf4ad4fe74954acf2effc9a69c7b32614a4689b2b62d79637ae12ae93f"
    end
    on_intel do
      url "https://github.com/briandilley/oc-swarm/releases/download/v0.1.0-beta.21/oc-swarm-linux-amd64.tar.gz"
      sha256 "ccc244431d000be23a912ed304e8ec79963607fcaebc9c34979e8f56f8aa0c40"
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
