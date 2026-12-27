class Ronyup < Formula
  desc "CLI for scaffolding RonyKIT workspaces, features, and MCP tooling"
  homepage "https://github.com/clubpay/ronykit/tree/main/ronyup"
  version "0.6.21"
  license "BSD-3-Clause"

  on_macos do
    on_intel do
      url "https://github.com/clubpay/ronykit/releases/download/ronyup%2Fv0.6.21/ronyup_0.6.21_darwin_amd64.tar.gz"
      sha256 "cc29cfa0ad71236a8f206fe0a702f3152a02b3d2685e68b075d7dce312c6bf2a"
    end
    on_arm do
      url "https://github.com/clubpay/ronykit/releases/download/ronyup%2Fv0.6.21/ronyup_0.6.21_darwin_arm64.tar.gz"
      sha256 "8ccfb73e11ffdb9a5e51e847b0b174d049a77db4eb907f6ee148cf8e3730914c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/clubpay/ronykit/releases/download/ronyup%2Fv0.6.21/ronyup_0.6.21_linux_amd64.tar.gz"
      sha256 "b731078c448f8dfe6c4abbae612dfc7e825caa1193e802e787ba22f35865cbc6"
    end
    on_arm do
      url "https://github.com/clubpay/ronykit/releases/download/ronyup%2Fv0.6.21/ronyup_0.6.21_linux_arm64.tar.gz"
      sha256 "c8b1916cd3179c8448a9e6dc575efbc2421969c0ee7f1287d6c59dbbceb0a338"
    end
  end

  def install
    bin.install "ronyup"
  end

  test do
    assert_match "ronyup", shell_output("#{bin}/ronyup --help")
  end
end
