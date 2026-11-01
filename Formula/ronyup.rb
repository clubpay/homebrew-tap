class Ronyup < Formula
  desc "CLI for scaffolding RonyKIT workspaces, features, and MCP tooling"
  homepage "https://github.com/clubpay/ronykit/tree/main/ronyup"
  version "0.6.10"
  license "BSD-3-Clause"

  on_macos do
    on_intel do
      url "https://github.com/clubpay/ronykit/releases/download/ronyup%2Fv0.6.10/ronyup_0.6.10_darwin_amd64.tar.gz"
      sha256 "2054b35c4e3cae7a62bbc7c5435f798312fc82a731aa56ec20e4335712b34f08"
    end
    on_arm do
      url "https://github.com/clubpay/ronykit/releases/download/ronyup%2Fv0.6.10/ronyup_0.6.10_darwin_arm64.tar.gz"
      sha256 "986069234b700282f53da9750517a9d3fb17687dccbcb07ff6001060a4cbd6db"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/clubpay/ronykit/releases/download/ronyup%2Fv0.6.10/ronyup_0.6.10_linux_amd64.tar.gz"
      sha256 "51f16e80751f945c5914fb17e60cec12335c59d80b3c7797cc95fea4a9234a44"
    end
    on_arm do
      url "https://github.com/clubpay/ronykit/releases/download/ronyup%2Fv0.6.10/ronyup_0.6.10_linux_arm64.tar.gz"
      sha256 "d93b4390e4f263155bc5e6953a0c1dcbc9b73b92f4ebbdc6466ec1bf573dbb4d"
    end
  end

  def install
    bin.install "ronyup"
  end

  test do
    assert_match "ronyup", shell_output("#{bin}/ronyup --help")
  end
end
