class Pause < Formula
  desc "Chat with other developers while your coding agent works"
  homepage "https://www.paus.ing"
  license "MIT"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.9"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "d60a0df90c947f48fbc9e04dea1a32420c7e930d4e01870376b4bebd15f00da7"
    sha256 cellar: :any_skip_relocation, big_sur:       "89103a4d5795ad025cd30cd434dcb7bced13a758713fca2b5fdd352eb9fad75c"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "3dfdb27b4e5a9915a555bb0e6880fe43f2258f7b8cc6bb2d2491047fa8096769"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "3a63b77ff1f90d8de1163d7849b89abec76c14c7389de12d996302376f66acfa"
  end

  on_macos do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.9/pause_0.3.9_darwin_arm64.tar.gz"
      sha256 "d97482ded3bf574890c36130a9609b18dd7b018af30b97a6cd139074eb6e04e9"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.9/pause_0.3.9_darwin_amd64.tar.gz"
      sha256 "e1cd872bbea00aa2132cd4efb25964bfa3dffd3b0f0335f7b56cabf14db3ad52"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.9/pause_0.3.9_linux_arm64.tar.gz"
      sha256 "c6f742ed0b5649cbfe0f32106d0666f5d228f9f63a31454588d3b6f8abfa8cdc"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.9/pause_0.3.9_linux_amd64.tar.gz"
      sha256 "182fb7ae506679c9c7cc91585fa21626ba095373c71aa8d70dbeff9b64f0e725"
    end
  end

  def install
    bin.install "pause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pause version")
  end
end
