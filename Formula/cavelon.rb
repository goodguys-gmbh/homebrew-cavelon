# Written by the release workflow of https://github.com/goodguys-gmbh/cavelon-dev-kit (packaging/render.mjs).
class Cavelon < Formula
  desc "CLI and MCP server for building Cavelon solutions with a coding agent"
  homepage "https://github.com/goodguys-gmbh/cavelon-dev-kit"
  version "0.4.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/goodguys-gmbh/cavelon-dev-kit/releases/download/v0.4.0/cavelon-darwin-arm64"
      sha256 "b13f469f9cc15355f994968a9ec73a8fd57cb34d231115a970767473949d3ff9"
    end
    on_intel do
      url "https://github.com/goodguys-gmbh/cavelon-dev-kit/releases/download/v0.4.0/cavelon-darwin-x64"
      sha256 "67d8b8586bf8fcbd1593df6f871cdb65aa135e7b7d63c2a3268a74d693362232"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/goodguys-gmbh/cavelon-dev-kit/releases/download/v0.4.0/cavelon-linux-arm64"
      sha256 "c4e9573da0afea4ff485be5284c6d0a56ade59d960c6b4402fe6218e006fc290"
    end
    on_intel do
      url "https://github.com/goodguys-gmbh/cavelon-dev-kit/releases/download/v0.4.0/cavelon-linux-x64"
      sha256 "3fd5302ae196a05e6431b43c236d49b8a78a27427091f33d11f5228f9b8ef54c"
    end
  end

  def install
    bin.install Dir["cavelon-*"].first => "cavelon"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/cavelon --version").lines.first.strip
  end
end
