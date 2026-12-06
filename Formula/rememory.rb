class Rememory < Formula
  desc "A digital safe with multiple keys, held by people you trust"
  homepage "https://github.com/eljojo/rememory"
  version "0.0.24"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/eljojo/rememory/releases/download/v0.0.24/rememory-darwin-arm64"
      sha256 "52167b0a3021122ac68ea2dd2b898a86202434dec2c9a9f674c30d3c8e2f8294"
    end
    on_intel do
      url "https://github.com/eljojo/rememory/releases/download/v0.0.24/rememory-darwin-amd64"
      sha256 "3df1aafc6013cbbc514158b9e896ec0fbdaa36b93b123eafbbc92b58f1e6e9e2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eljojo/rememory/releases/download/v0.0.24/rememory-linux-arm64"
      sha256 "2012860ef282ca15602340f08a19e5463aa748f53d03669ca2d00c3a752b65ea"
    end
    on_intel do
      url "https://github.com/eljojo/rememory/releases/download/v0.0.24/rememory-linux-amd64"
      sha256 "2d807fc8efce4dc681fa7b2728978164298e40a77b88990352ebe7f4fdbffa8d"
    end
  end

  def install
    bin.install Dir.glob("rememory-*").first => "rememory"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rememory --version")
  end
end
