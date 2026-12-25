class Pause < Formula
  desc "Chat with other developers while your coding agent works"
  homepage "https://www.paus.ing"
  license "MIT"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.17"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "d4c2faada0c1bfa3395afc184e0ee9a604b72f2b8aa618f691cac9f5932b36ab"
    sha256 cellar: :any_skip_relocation, big_sur:       "86e003ad0fbf88d4d0fcd11dbd128e06245d990c20082a16a2523c9077ad0c2a"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "df8bc9269605786b28ac6a6e231c6e6cdcddb6e18e0b81fb7dc7d8595244bf70"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "b7e695aef07d1a04d9a6e251633dfed8e0190b160485233090c7726107e3f05f"
  end

  on_macos do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.17/pause_0.3.17_darwin_arm64.tar.gz"
      sha256 "68e1fa6be3bb022a15b0e1003a5620844a62a2bd2cf7885b97a5b05cc52b4652"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.17/pause_0.3.17_darwin_amd64.tar.gz"
      sha256 "907c772a1f2e56e357985a65f3d1a4399206cd5fdc057d8545d936e35a0ef53c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.17/pause_0.3.17_linux_arm64.tar.gz"
      sha256 "9220e0f08f0c4a2778f1e78412dab2f74ec869857c273af42342b44d7e0ba8fd"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.17/pause_0.3.17_linux_amd64.tar.gz"
      sha256 "69683260493421b16ceac717f450dd7ebb931c15140188b0372d27f146d36cca"
    end
  end

  def install
    bin.install "pause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pause version")
  end
end
