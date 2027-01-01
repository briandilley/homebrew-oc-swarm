# ./update writes this file. Change it there.
class OcSwarm < Formula
  desc "Install, update and look after an OpenCode Swarm server and its hosts"
  homepage "https://ocswarm.com/"
  version "0.1.0-beta.17"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/briandilley/oc-swarm/releases/download/v0.1.0-beta.17/oc-swarm-macos-arm64.tar.gz"
      sha256 "d9b8f77484b0fc3ca03e3e9c4df3c423cd97a59c222874027c8900cafc0bdeaa"
    end
    on_intel do
      url "https://github.com/briandilley/oc-swarm/releases/download/v0.1.0-beta.17/oc-swarm-macos-amd64.tar.gz"
      sha256 "c8a7a7bbb33aad37f9590e0e37cb61dca36fd95255c972e080b2f105d1d1b5be"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/briandilley/oc-swarm/releases/download/v0.1.0-beta.17/oc-swarm-linux-arm64.tar.gz"
      sha256 "0c03d370f093dff2810079632b732e409572028a4f64006879a0dc5b9063d40d"
    end
    on_intel do
      url "https://github.com/briandilley/oc-swarm/releases/download/v0.1.0-beta.17/oc-swarm-linux-amd64.tar.gz"
      sha256 "976da9301e7b59c20dbd7f319c3b266b9833c836aa6d006ba696df0625190085"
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
