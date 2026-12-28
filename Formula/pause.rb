class Pause < Formula
  desc "Chat with other developers while your coding agent works"
  homepage "https://www.paus.ing"
  license "MIT"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.19"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "4e421545c568aa48ce23fcb60861fc5cf1760ee2adf016686366e77dd2e7f70d"
    sha256 cellar: :any_skip_relocation, big_sur:       "688880b5df4d9852ca5457ccfa00732322ae09f94a4d239019f0725615ae5b45"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "c066345668b4d0bfdea9362b659b420fe1e9d7ca4197ecf2362b7bd94cf6795d"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "b75bd92b0c1c470c4ec2f44e36be426a31b8c5441ccf780e337dc6bb50e84570"
  end

  on_macos do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.19/pause_0.3.19_darwin_arm64.tar.gz"
      sha256 "b47066dd5d518f4a71936fa6ff3b4848a606fdf4771264dcc4076e0b30c6e9c1"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.19/pause_0.3.19_darwin_amd64.tar.gz"
      sha256 "8287336d1decfe7cf70ba330e90c2c473d3422eba6d6a4cf514b063c468651b9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.19/pause_0.3.19_linux_arm64.tar.gz"
      sha256 "c7891a43b10ad15deb693666d6dbacacc78e951176eeeaedc09868f719db3fa7"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.19/pause_0.3.19_linux_amd64.tar.gz"
      sha256 "2b1b4aff2b6d79039036465cd442d7a52a47a52db8a7d897fb19b0a40a041e00"
    end
  end

  def install
    bin.install "pause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pause version")
  end
end
