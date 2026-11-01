class Ronyup < Formula
  desc "CLI for scaffolding RonyKIT workspaces, features, and MCP tooling"
  homepage "https://github.com/clubpay/ronykit/tree/main/ronyup"
  version "0.6.10"
  license "BSD-3-Clause"

  on_macos do
    on_intel do
      url "https://github.com/clubpay/ronykit/releases/download/ronyup%2Fv0.6.10/ronyup_0.6.10_darwin_amd64.tar.gz"
      sha256 "c7040d336130bb34554ce642f5dc85fc3a8c2dc8e925e1ad5bfc79fb6ffd05c6"
    end
    on_arm do
      url "https://github.com/clubpay/ronykit/releases/download/ronyup%2Fv0.6.10/ronyup_0.6.10_darwin_arm64.tar.gz"
      sha256 "94dcc186c30d18e660012edf53a7b8bb527eea91c69da80459d1b374b53f9fed"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/clubpay/ronykit/releases/download/ronyup%2Fv0.6.10/ronyup_0.6.10_linux_amd64.tar.gz"
      sha256 "182a67bfabf1180b120387045adc6d4b28c7c07c595084329b6fa5fe187ac41c"
    end
    on_arm do
      url "https://github.com/clubpay/ronykit/releases/download/ronyup%2Fv0.6.10/ronyup_0.6.10_linux_arm64.tar.gz"
      sha256 "f7425cedf0527bd74b33d8ef33d80964d16b8c8a55cd21e441b099bed6df66c1"
    end
  end

  def install
    bin.install "ronyup"
  end

  test do
    assert_match "ronyup", shell_output("#{bin}/ronyup --help")
  end
end
