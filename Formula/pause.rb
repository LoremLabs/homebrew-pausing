class Pause < Formula
  desc "Chat with other developers while your coding agent works"
  homepage "https://www.paus.ing"
  license "MIT"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.18"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "91b5ea6970eb6ad0d99a024d12d06016660c27ea51a4935188c296647e830a31"
    sha256 cellar: :any_skip_relocation, big_sur:       "6cb0706ebd2ae156152548b52401dce0af3634250f0e2f5ddf4a6b1923fdc219"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "7c58abf1d73e8a084c32b4eee9727c2b455b61cb48c9ea760cba61cdf275fa23"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "e4a06c4f390993736fb60d20eb76bca821a8edb3fa18f08d95122c8967cd3ca5"
  end

  on_macos do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.18/pause_0.3.18_darwin_arm64.tar.gz"
      sha256 "b2d703f0e37ad8659c7675750f54f944fb0656e7a63a53c05bcd6a13c85b0ebd"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.18/pause_0.3.18_darwin_amd64.tar.gz"
      sha256 "7c03489050b6519735b33fd60b231ab87bd7aa19e87c1fe64be9dc6b4c9cf0a8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.18/pause_0.3.18_linux_arm64.tar.gz"
      sha256 "ccedef1cab3110e5c98130eb78a8a25b741cfe7b2b5bc3ba77500e386212dda5"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.18/pause_0.3.18_linux_amd64.tar.gz"
      sha256 "5fc8c819e0b22ad49bf23475783c71a07f7df317dc87d79d6739238ef97a81d9"
    end
  end

  def install
    bin.install "pause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pause version")
  end
end
