# ./update writes this file. Change it there.
class OcSwarm < Formula
  desc "Install, update and look after an OpenCode Swarm server and its hosts"
  homepage "https://ocswarm.com/"
  version "0.1.0-beta.25"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/briandilley/oc-swarm/releases/download/v0.1.0-beta.25/oc-swarm-macos-arm64.tar.gz"
      sha256 "ba4d50cc8f6a78d563e27ce9f130bd693f63aeea91f99e13b157d7097389a7be"
    end
    on_intel do
      url "https://github.com/briandilley/oc-swarm/releases/download/v0.1.0-beta.25/oc-swarm-macos-amd64.tar.gz"
      sha256 "4af3ecaa34f8b81e035436e66702712ae35587632aa795bf9125cd10c4801abb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/briandilley/oc-swarm/releases/download/v0.1.0-beta.25/oc-swarm-linux-arm64.tar.gz"
      sha256 "17c8259b7fc81cbac85709b3ac4d83ba39ad4f94d31b0c9c71b8be33ca92808a"
    end
    on_intel do
      url "https://github.com/briandilley/oc-swarm/releases/download/v0.1.0-beta.25/oc-swarm-linux-amd64.tar.gz"
      sha256 "efc80e9d6e6982bc877aedbe51930e8364223bcc1be290200ebf0b1437bc5cbf"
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
