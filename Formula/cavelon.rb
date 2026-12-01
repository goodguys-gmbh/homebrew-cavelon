# Written by the release workflow of https://github.com/goodguys-gmbh/cavelon-dev-kit (packaging/render.mjs).
class Cavelon < Formula
  desc "CLI and MCP server for building Cavelon solutions with a coding agent"
  homepage "https://github.com/goodguys-gmbh/cavelon-dev-kit"
  version "0.2.21"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/goodguys-gmbh/cavelon-dev-kit/releases/download/v0.2.21/cavelon-darwin-arm64"
      sha256 "cff4744aa410b431e3a0dde46fbbb7f276140598c306e27f355f17f40c5458b9"
    end
    on_intel do
      url "https://github.com/goodguys-gmbh/cavelon-dev-kit/releases/download/v0.2.21/cavelon-darwin-x64"
      sha256 "99eaa7638090935ef58830a59220ece96f2dfe41835de6c2f62ed47531418d1c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/goodguys-gmbh/cavelon-dev-kit/releases/download/v0.2.21/cavelon-linux-arm64"
      sha256 "a63b6d291a5b75f2d62fa68ce390eeb60efdded7e538feaeb5a90935c5669b66"
    end
    on_intel do
      url "https://github.com/goodguys-gmbh/cavelon-dev-kit/releases/download/v0.2.21/cavelon-linux-x64"
      sha256 "2d917a720744b93911dc13736164faae0ca62315566fb518235500bd5dc37f69"
    end
  end

  def install
    bin.install Dir["cavelon-*"].first => "cavelon"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/cavelon --version").lines.first.strip
  end
end
