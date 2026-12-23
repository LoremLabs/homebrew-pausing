class Pause < Formula
  desc "Chat with other developers while your coding agent works"
  homepage "https://www.paus.ing"
  license "MIT"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.12"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "1cbc6e009413d9a9bee455673a063337517ea8f16973e1f8985b59fd53716140"
    sha256 cellar: :any_skip_relocation, big_sur:       "dbd793b8788278f0b37f9e31767052d55609572c48da9d4fe17c0afdb87aeddb"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "628d5db9fdb370f716501628296e7fe41c02ef93513b2baae20e41ee27f26055"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "89a82d9182274aff7ad7f23f53ccbcf39cb16e6d25b7c27a9070445fcfa86322"
  end

  on_macos do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.12/pause_0.3.12_darwin_arm64.tar.gz"
      sha256 "7f008f7aa84fdf1f738bdc7a2e233dbefa08ce66ea5269906f2611438d87feef"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.12/pause_0.3.12_darwin_amd64.tar.gz"
      sha256 "65506e5e8e8d076d48080a52cf6157ce8b95a0212509ce20b6bf48f9fcd3ccda"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.12/pause_0.3.12_linux_arm64.tar.gz"
      sha256 "b009155ad17f349292d26c5aec8a4e818163cf3726ce587883fa1aaabd420fd1"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.12/pause_0.3.12_linux_amd64.tar.gz"
      sha256 "c6251ce9f9f6b5c805d8d91799dcad22cf8fda2f877575165b1c678f3b3f07da"
    end
  end

  def install
    bin.install "pause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pause version")
  end
end
