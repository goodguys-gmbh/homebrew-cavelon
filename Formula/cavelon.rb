# Written by the release workflow of https://github.com/goodguys-gmbh/cavelon-dev-kit (packaging/render.mjs).
class Cavelon < Formula
  desc "CLI and MCP server for building Cavelon solutions with a coding agent"
  homepage "https://github.com/goodguys-gmbh/cavelon-dev-kit"
  version "0.3.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/goodguys-gmbh/cavelon-dev-kit/releases/download/v0.3.1/cavelon-darwin-arm64"
      sha256 "6f64593a80c60682dc380ac31e5f790e6d646e4866bcd8a8563a10739f9c6094"
    end
    on_intel do
      url "https://github.com/goodguys-gmbh/cavelon-dev-kit/releases/download/v0.3.1/cavelon-darwin-x64"
      sha256 "452d1e67923d563fbeb06f52284fff28dacd71705bff144980bd3864ebe532ac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/goodguys-gmbh/cavelon-dev-kit/releases/download/v0.3.1/cavelon-linux-arm64"
      sha256 "1f96a611e72b09daaa5479abd7cc2d0bf7a79f132617a7cdced24034a13ca4cd"
    end
    on_intel do
      url "https://github.com/goodguys-gmbh/cavelon-dev-kit/releases/download/v0.3.1/cavelon-linux-x64"
      sha256 "0f85019daff7b7ecd6218d48f4199e91e789f591e6ddc21f22c0ed5a93a407df"
    end
  end

  def install
    bin.install Dir["cavelon-*"].first => "cavelon"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/cavelon --version").lines.first.strip
  end
end
