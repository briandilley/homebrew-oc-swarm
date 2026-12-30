# ./update writes this file. Change it there.
class OcSwarm < Formula
  desc "Install, update and look after an OpenCode Swarm server and its hosts"
  homepage "https://ocswarm.com/"
  version "0.1.0-beta.12"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/briandilley/oc-swarm/releases/download/v0.1.0-beta.12/oc-swarm-macos-arm64.tar.gz"
      sha256 "3f1def1f986c76353ba342458e3aa4668eca8ad428145b274524453ec0ad3edc"
    end
    on_intel do
      url "https://github.com/briandilley/oc-swarm/releases/download/v0.1.0-beta.12/oc-swarm-macos-amd64.tar.gz"
      sha256 "6d71a48362edb2a68d1d8834b52bda8656ce62440e76d43b679824c334da4874"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/briandilley/oc-swarm/releases/download/v0.1.0-beta.12/oc-swarm-linux-arm64.tar.gz"
      sha256 "b1ab67d5be0f366b626045a1868f57b5ad9026774d1f813465fbb300c47b7127"
    end
    on_intel do
      url "https://github.com/briandilley/oc-swarm/releases/download/v0.1.0-beta.12/oc-swarm-linux-amd64.tar.gz"
      sha256 "8a0bf6b41b65309bbf0080d3b17bee7902ac6425ffc1e3344da85403f87c056b"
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
