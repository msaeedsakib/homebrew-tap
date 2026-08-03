class ImsgMcp < Formula
  desc "Read-only MCP server for local iMessage history"
  homepage "https://github.com/msaeedsakib/imsg-mcp"
  license "GPL-3.0-or-later"
  version "0.1.0"

  on_arm do
    url "https://github.com/msaeedsakib/imsg-mcp/releases/download/v0.1.0/imsg-mcp-aarch64-apple-darwin.tar.gz"
    sha256 "66ca913436735e902912aba99bc2b1a7dda1b0f6b5463263ebb2e76f94342c4e"
  end

  on_intel do
    url "https://github.com/msaeedsakib/imsg-mcp/releases/download/v0.1.0/imsg-mcp-x86_64-apple-darwin.tar.gz"
    sha256 "f2e77925bff2d4629c9b710bdffd768661c369a9854dedbf2a5379e4ba45316b"
  end

  def install
    bin.install "imsg-mcp"
  end

  test do
    assert_predicate bin/"imsg-mcp", :exist?
  end
end
