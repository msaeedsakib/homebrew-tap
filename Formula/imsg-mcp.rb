class ImsgMcp < Formula
  desc "Read-only MCP server for local iMessage history"
  homepage "https://github.com/msaeedsakib/imsg-mcp"
  license "GPL-3.0-or-later"
  version "0.1.1"

  on_arm do
    url "https://github.com/msaeedsakib/imsg-mcp/releases/download/v0.1.1/imsg-mcp-aarch64-apple-darwin.tar.gz"
    sha256 "bdb75dadd73e26b50f215ced2c42b22380f6bcfaddb10ec7f41839efaff7a39e"
  end

  on_intel do
    url "https://github.com/msaeedsakib/imsg-mcp/releases/download/v0.1.1/imsg-mcp-x86_64-apple-darwin.tar.gz"
    sha256 "c265629a473b1de516f91977c84d9e27f7605c14b582cc12a0a4896b84317eac"
  end

  def install
    bin.install "imsg-mcp"
  end

  test do
    assert_predicate bin/"imsg-mcp", :exist?
  end
end
