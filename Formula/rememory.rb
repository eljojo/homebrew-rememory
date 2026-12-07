class Rememory < Formula
  desc "A digital safe with multiple keys, held by people you trust"
  homepage "https://github.com/eljojo/rememory"
  version "0.0.25"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/eljojo/rememory/releases/download/v0.0.25/rememory-darwin-arm64"
      sha256 "fe5cce588282d563e10f05260e7403b17fbdd696089eb48e03d8d5340cf2d512"
    end
    on_intel do
      url "https://github.com/eljojo/rememory/releases/download/v0.0.25/rememory-darwin-amd64"
      sha256 "e5fbc01e12df37d0a58a2f346ddb9eb0dd8f63b87ff90b33b4a1a77936fc6983"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eljojo/rememory/releases/download/v0.0.25/rememory-linux-arm64"
      sha256 "983800563461a0bf1406d5afe0046274df140bb2ccffa55099523713806e544b"
    end
    on_intel do
      url "https://github.com/eljojo/rememory/releases/download/v0.0.25/rememory-linux-amd64"
      sha256 "a95211755b55b27b4c5015c729ebabb3d8a1048a564300ff824b405a7eaac716"
    end
  end

  def install
    bin.install Dir.glob("rememory-*").first => "rememory"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rememory --version")
  end
end
