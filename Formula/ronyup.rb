class Ronyup < Formula
  desc "CLI for scaffolding RonyKIT workspaces, features, and MCP tooling"
  homepage "https://github.com/clubpay/ronykit/tree/main/ronyup"
  version "0.6.11"
  license "BSD-3-Clause"

  on_macos do
    on_intel do
      url "https://github.com/clubpay/ronykit/releases/download/ronyup%2Fv0.6.11/ronyup_0.6.11_darwin_amd64.tar.gz"
      sha256 "260f3a33444fe25a6533eccad8705823dbfd74d45716281cd5c8837434608268"
    end
    on_arm do
      url "https://github.com/clubpay/ronykit/releases/download/ronyup%2Fv0.6.11/ronyup_0.6.11_darwin_arm64.tar.gz"
      sha256 "c658f75f2f3fd6047d20a105c393e8e37cd512cd1f579c0d0e20f240116cc1de"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/clubpay/ronykit/releases/download/ronyup%2Fv0.6.11/ronyup_0.6.11_linux_amd64.tar.gz"
      sha256 "87e1e47e1f3fe0638468ef0eee0f4488a00f73b2926fc590b33b35094b0ba5ad"
    end
    on_arm do
      url "https://github.com/clubpay/ronykit/releases/download/ronyup%2Fv0.6.11/ronyup_0.6.11_linux_arm64.tar.gz"
      sha256 "473c7c6b567b06c367e8c195bb821fdd4c6211a0e18348221012404a7b538a20"
    end
  end

  def install
    bin.install "ronyup"
  end

  test do
    assert_match "ronyup", shell_output("#{bin}/ronyup --help")
  end
end
