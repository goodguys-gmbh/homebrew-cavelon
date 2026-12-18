# Written by the release workflow of https://github.com/goodguys-gmbh/cavelon-dev-kit (packaging/render.mjs).
class Cavelon < Formula
  desc "CLI and MCP server for building Cavelon solutions with a coding agent"
  homepage "https://github.com/goodguys-gmbh/cavelon-dev-kit"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/goodguys-gmbh/cavelon-dev-kit/releases/download/v0.3.0/cavelon-darwin-arm64"
      sha256 "3309a1f171bfbecd8283847336cdf116947d4ec49a6b7b1a3dd0f5079515b8d1"
    end
    on_intel do
      url "https://github.com/goodguys-gmbh/cavelon-dev-kit/releases/download/v0.3.0/cavelon-darwin-x64"
      sha256 "2423dbc04eb622ccc095494c3372e6a69b8bb590b60fa2a08fc701f10c83468b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/goodguys-gmbh/cavelon-dev-kit/releases/download/v0.3.0/cavelon-linux-arm64"
      sha256 "74153fc3f3bb7c3647b151f718babc85381d849691712ef4257f5dec7bc11b4f"
    end
    on_intel do
      url "https://github.com/goodguys-gmbh/cavelon-dev-kit/releases/download/v0.3.0/cavelon-linux-x64"
      sha256 "ce31716d519051b8e9955b763548847360631fbac6e960dbbbbf68deda630b91"
    end
  end

  def install
    bin.install Dir["cavelon-*"].first => "cavelon"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/cavelon --version").lines.first.strip
  end
end
