class Pause < Formula
  desc "Chat with other developers while your coding agent works"
  homepage "https://www.paus.ing"
  license "MIT"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.8"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "ea45656f2872d769a6aa7760b0283dfdc071a9c011b10b7c631442a9749d0fff"
    sha256 cellar: :any_skip_relocation, big_sur:       "ba17cb0571310227cc1ecf2ed8fc2272aa5f8a385ae4bda913b8fb75380be17d"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "f7d0de2aeaf165f8aac9151b66747cceee580f7575fde7fb13e2208c81ff3f1f"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "2f276488ec3d54d8d74cd818cc5884a17b02c158ff65c35cdf403ef852fb7e4a"
  end

  on_macos do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.8/pause_0.3.8_darwin_arm64.tar.gz"
      sha256 "cd6538938fb0a4dfb361bebd734193e3adbf5bc7f4865e82b8189826595a8bcd"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.8/pause_0.3.8_darwin_amd64.tar.gz"
      sha256 "b28df75a2d7a0c080fcdcccb9887baf6de71f2356d4c20fe92a97bd1e3dde401"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.8/pause_0.3.8_linux_arm64.tar.gz"
      sha256 "bb278fa39ab975333c5673d93e04b00000327fa6476de4a6e30d81a822bd4a74"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.8/pause_0.3.8_linux_amd64.tar.gz"
      sha256 "87d7a8cc7e0371e67b22f18c123cfa22a7d6d8a533ef47dba33870539060adaf"
    end
  end

  def install
    bin.install "pause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pause version")
  end
end
