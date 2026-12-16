class Pause < Formula
  desc "Chat with other developers while your coding agent works"
  homepage "https://www.paus.ing"
  license "MIT"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.2.4"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "8ba218989366fd571287d74544e04e29c83f87dd53cb990ab8337b9ffe3e69fb"
    sha256 cellar: :any_skip_relocation, big_sur:       "ebc252b2451e047808f7d800f57d84dccaca4a1d54bf1da9a4ad97dc8bf46c66"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "337943a4548b2a9ee0152ef8248f356d52ff9abdf7db77a6c873684e76af78a2"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "b1363513229b92cdea13563b79d64f59d9280ba5046721cc149758d6bca33637"
  end

  on_macos do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.2.4/pause_0.2.4_darwin_arm64.tar.gz"
      sha256 "895288bb05df00cb3ae845d31704ddc0c6595f2119758167feb44b03ae518606"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.2.4/pause_0.2.4_darwin_amd64.tar.gz"
      sha256 "0f6d041573502d0d2ea1cca06105bb2fb856d9b3803a0dcba99b4c2bcec5acaa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.2.4/pause_0.2.4_linux_arm64.tar.gz"
      sha256 "18e7ac9d68919f4c3ab9ae099f3da8dda88a3393718ae2b0bbb69a7709515163"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.2.4/pause_0.2.4_linux_amd64.tar.gz"
      sha256 "39e852251f0670f8228f0aba9b819302baab6c2dce233523804e298bcbff0c64"
    end
  end

  def install
    bin.install "pause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pause version")
  end
end
