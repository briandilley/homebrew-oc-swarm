# ./update writes this file. Change it there.
class OcSwarm < Formula
  desc "Install, update and look after an OpenCode Swarm server and its hosts"
  homepage "https://ocswarm.com/"
  version "0.1.0-beta.14"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/briandilley/oc-swarm/releases/download/v0.1.0-beta.14/oc-swarm-macos-arm64.tar.gz"
      sha256 "eb24684b86a08a2f0a4ed83928212b62c562b78481c9cc88758c707687b66817"
    end
    on_intel do
      url "https://github.com/briandilley/oc-swarm/releases/download/v0.1.0-beta.14/oc-swarm-macos-amd64.tar.gz"
      sha256 "4dba4ba494b17105e6eacac46c69a266ecec81a46e13945d724d75a4804bacda"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/briandilley/oc-swarm/releases/download/v0.1.0-beta.14/oc-swarm-linux-arm64.tar.gz"
      sha256 "3a3f82a4d54b8db8de8cbef16357dab65236bfcaa08064f87bc1273de40cbd75"
    end
    on_intel do
      url "https://github.com/briandilley/oc-swarm/releases/download/v0.1.0-beta.14/oc-swarm-linux-amd64.tar.gz"
      sha256 "d6f623f019a980adbbd8b6208a35728b0e22d08c8199182ac1a09c361efcb206"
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
