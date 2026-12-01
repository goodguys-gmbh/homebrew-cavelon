# Written by the release workflow of https://github.com/goodguys-gmbh/cavelon-dev-kit (packaging/render.mjs).
class Cavelon < Formula
  desc "CLI and MCP server for building Cavelon solutions with a coding agent"
  homepage "https://github.com/goodguys-gmbh/cavelon-dev-kit"
  version "0.2.22"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/goodguys-gmbh/cavelon-dev-kit/releases/download/v0.2.22/cavelon-darwin-arm64"
      sha256 "266f28f06e205af1ec9698e8c9938ff767560294b1793236c1916b679de5e333"
    end
    on_intel do
      url "https://github.com/goodguys-gmbh/cavelon-dev-kit/releases/download/v0.2.22/cavelon-darwin-x64"
      sha256 "eb5ca253ef822700ed94bf35b11fa8a664e85b4fd92c0883a3c8d4cb69f89ad0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/goodguys-gmbh/cavelon-dev-kit/releases/download/v0.2.22/cavelon-linux-arm64"
      sha256 "5996bbcba5632542bddb1e4d1802e0d91ab118c9b72ebf028d4d11b5f025fb45"
    end
    on_intel do
      url "https://github.com/goodguys-gmbh/cavelon-dev-kit/releases/download/v0.2.22/cavelon-linux-x64"
      sha256 "038517d48e73c87c901e480c453bdb27e47a0b228fd67304f971410cf92f7532"
    end
  end

  def install
    bin.install Dir["cavelon-*"].first => "cavelon"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/cavelon --version").lines.first.strip
  end
end
