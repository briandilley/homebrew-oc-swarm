# ./update writes this file. Change it there.
class OcSwarm < Formula
  desc "Install, update and look after an OpenCode Swarm server and its hosts"
  homepage "https://ocswarm.com/"
  version "0.1.0-beta.11"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/briandilley/oc-swarm/releases/download/v0.1.0-beta.11/oc-swarm-macos-arm64.tar.gz"
      sha256 "58c4352464cf02dec422962f470023026f8b2594c6e8c3ec7ab5cb2923810865"
    end
    on_intel do
      url "https://github.com/briandilley/oc-swarm/releases/download/v0.1.0-beta.11/oc-swarm-macos-amd64.tar.gz"
      sha256 "236230b1b2860c83cd2067b9c2edf1dd53bf287ee815b3ea7c7e4e30e442fcb5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/briandilley/oc-swarm/releases/download/v0.1.0-beta.11/oc-swarm-linux-arm64.tar.gz"
      sha256 "d82513e350d85ce13b67bffd77c838d50f8bedcc5c3e5ee7455464560f1575d7"
    end
    on_intel do
      url "https://github.com/briandilley/oc-swarm/releases/download/v0.1.0-beta.11/oc-swarm-linux-amd64.tar.gz"
      sha256 "4b190383e1816aebece4673fc9879546958f80f6ee9793170bb882a8a33a4c32"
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
