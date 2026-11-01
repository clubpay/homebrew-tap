class Ronyup < Formula
  desc "CLI for scaffolding RonyKIT workspaces, features, and MCP tooling"
  homepage "https://github.com/clubpay/ronykit/tree/main/ronyup"
  version "0.6.12"
  license "BSD-3-Clause"

  on_macos do
    on_intel do
      url "https://github.com/clubpay/ronykit/releases/download/ronyup%2Fv0.6.12/ronyup_0.6.12_darwin_amd64.tar.gz"
      sha256 "f51f4ba76243807139aba820ba236d34320e17a2db6945fb1d50919af0a9d3ba"
    end
    on_arm do
      url "https://github.com/clubpay/ronykit/releases/download/ronyup%2Fv0.6.12/ronyup_0.6.12_darwin_arm64.tar.gz"
      sha256 "a5b2dc71417f64c9725d056bba1612a061297b404c3ce32493214cb932ddd1bc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/clubpay/ronykit/releases/download/ronyup%2Fv0.6.12/ronyup_0.6.12_linux_amd64.tar.gz"
      sha256 "6fec5e30024417b02edf82c8153b89a54141531425ac4f76e782590753bfea83"
    end
    on_arm do
      url "https://github.com/clubpay/ronykit/releases/download/ronyup%2Fv0.6.12/ronyup_0.6.12_linux_arm64.tar.gz"
      sha256 "abfde3712e67a5d70824046dd295feebadc6285ebc010c2f398b75c3ccca5091"
    end
  end

  def install
    bin.install "ronyup"
  end

  test do
    assert_match "ronyup", shell_output("#{bin}/ronyup --help")
  end
end
