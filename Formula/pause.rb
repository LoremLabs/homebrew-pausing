class Pause < Formula
  desc "Chat with other developers while your coding agent works"
  homepage "https://www.paus.ing"
  license "MIT"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "af2d1a8fc25854cd315533e637c207094b2456c26061ed36e6ab7d0c1f3cbd1c"
    sha256 cellar: :any_skip_relocation, big_sur:       "ff7d27d94a9984431108f8d8e3c610c0be8bd45facd04a0d934af1b9464f4548"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "2115b7df5987411058a1ea2dc9fcba01546ffc52a0bfb7eba5d28447407f307d"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "44a33e1961d658852ebbf1e011754becc16448ff2ea20176063abe2f64b9f370"
  end

  on_macos do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.0/pause_0.3.0_darwin_arm64.tar.gz"
      sha256 "9699e28eaeb85926ee2dc2d8c9bcc6fd220d0c8fd24f1057def9f83da176f1e0"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.0/pause_0.3.0_darwin_amd64.tar.gz"
      sha256 "b6192019e11fb571dd38bb311b7c77100b57b9e1c68cd9e37608daf95d9b8645"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.0/pause_0.3.0_linux_arm64.tar.gz"
      sha256 "fcf718c4bef587e68deb88a70579d551f9ad3857d50adf4539344b8364d3c0a8"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.0/pause_0.3.0_linux_amd64.tar.gz"
      sha256 "73ed7ac998262af376089bc11f8dd967390d784b2ede17d4754b7698ab280d43"
    end
  end

  def install
    bin.install "pause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pause version")
  end
end
