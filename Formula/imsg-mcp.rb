class ImsgMcp < Formula
  desc "Read-only MCP server for local iMessage history"
  homepage "https://github.com/msaeedsakib/imsg-mcp"
  license "GPL-3.0-or-later"
  version "0.1.0"

  on_arm do
    url "https://github.com/msaeedsakib/imsg-mcp/releases/download/v0.1.0/imsg-mcp-aarch64-apple-darwin.tar.gz"
    sha256 "e1c2b9205a684308add3716b0528165588ba61212efa060ab4effbb81919f30e"
  end

  on_intel do
    url "https://github.com/msaeedsakib/imsg-mcp/releases/download/v0.1.0/imsg-mcp-x86_64-apple-darwin.tar.gz"
    sha256 "db32908e947ac049158fb317cf9a4b06b1917766ce5c70ba360c814c551e6b18"
  end

  def install
    bin.install "imsg-mcp"
  end

  test do
    assert_predicate bin/"imsg-mcp", :exist?
  end
end
