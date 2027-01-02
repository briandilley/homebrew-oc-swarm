# ./update writes this file. Change it there.
class OcSwarm < Formula
  desc "Install, update and look after an OpenCode Swarm server and its hosts"
  homepage "https://ocswarm.com/"
  version "0.1.0-beta.24"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/briandilley/oc-swarm/releases/download/v0.1.0-beta.24/oc-swarm-macos-arm64.tar.gz"
      sha256 "3bb045d7cbb78cac5a9bc035aef44928176f5c6f6f6066bf69a81eef718b37fc"
    end
    on_intel do
      url "https://github.com/briandilley/oc-swarm/releases/download/v0.1.0-beta.24/oc-swarm-macos-amd64.tar.gz"
      sha256 "f684ae1fcf0541234cdd8c2ced4adbd8ac6c48f88edaca0f8cdef1491e46da2e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/briandilley/oc-swarm/releases/download/v0.1.0-beta.24/oc-swarm-linux-arm64.tar.gz"
      sha256 "aa7d970f9d904f79c24429a12dfbe13f22d4fa86895c570e76cd3bec09d6f778"
    end
    on_intel do
      url "https://github.com/briandilley/oc-swarm/releases/download/v0.1.0-beta.24/oc-swarm-linux-amd64.tar.gz"
      sha256 "92cab905f2917531900229b6a13a37d036eb66383fdbc2f7c6754bcb73f438be"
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
