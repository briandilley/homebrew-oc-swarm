# ./update writes this file. Change it there.
class OcSwarm < Formula
  desc "Install, update and look after an OpenCode Swarm server and its hosts"
  homepage "https://ocswarm.com/"
  version "0.1.0-beta.13"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/briandilley/oc-swarm/releases/download/v0.1.0-beta.13/oc-swarm-macos-arm64.tar.gz"
      sha256 "dd4bebb36b5946ee3b93b819f5c19d98aba136f8f05b408316ebc64311b1693c"
    end
    on_intel do
      url "https://github.com/briandilley/oc-swarm/releases/download/v0.1.0-beta.13/oc-swarm-macos-amd64.tar.gz"
      sha256 "952f834e3f76c216056633972328345f815d8f95ca40b2024904311760c1b077"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/briandilley/oc-swarm/releases/download/v0.1.0-beta.13/oc-swarm-linux-arm64.tar.gz"
      sha256 "bc960b70e765b4df6d8ab1ab7e944341aad453d8a4090fb3be3a27c9a291f417"
    end
    on_intel do
      url "https://github.com/briandilley/oc-swarm/releases/download/v0.1.0-beta.13/oc-swarm-linux-amd64.tar.gz"
      sha256 "786399ede80bcbdf91c4badb87aab2040ab24d7fd71be1e168b3afc2417da021"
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
