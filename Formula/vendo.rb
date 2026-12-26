class Vendo < Formula
  desc "Vendo CLI — manage your marketing data pipeline from the terminal"
  homepage "https://vendodata.com/open-source#vendo-cli"
  version "1.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vendo-analytics/vendo-cli/releases/download/cli-v1.2.0/vendo-darwin-arm64"
      sha256 "b121bcfd8f83ecc4fc44a0304e396f9a4b12f73ef8391e4052d4a970ae95a56b"
    end
    on_intel do
      url "https://github.com/vendo-analytics/vendo-cli/releases/download/cli-v1.2.0/vendo-darwin-x64"
      sha256 "f3d12d500b6f041e927b4a10a9df18dfab6f5e7d5aaaff022c07c39d792880d3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vendo-analytics/vendo-cli/releases/download/cli-v1.2.0/vendo-linux-arm64"
      sha256 "90ad84a4c48128fbb4ff9d9101ff59ab183dd387e048a0d7d751e1e022b92961"
    end
    on_intel do
      url "https://github.com/vendo-analytics/vendo-cli/releases/download/cli-v1.2.0/vendo-linux-x64"
      sha256 "60c43c0b9c11d273ff45970582a63c3ac8baba67890e2eb2c3f1dde2e6656d22"
    end
  end

  def install
    binary = Dir["vendo-*"].first
    bin.install binary => "vendo"
  end

  test do
    assert_match "vendo", shell_output("#{bin}/vendo --version")
  end
end
