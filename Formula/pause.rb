class Pause < Formula
  desc "Chat with other developers while your coding agent works"
  homepage "https://www.paus.ing"
  license "MIT"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.20"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "81e6a33b2fabeebfa2e303d7d6675e1f0789a04c83df19dd1d4e4b45c7bbdfec"
    sha256 cellar: :any_skip_relocation, big_sur:       "b48de12a70a9098f52a11a9e1d4842f072dd4377221763767d97ab4d30f95ee6"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "29594e2eb6560cf38a7f94c91ed0a1181cefdc4c7c12b295d258fd163f03d5d5"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "9ebcf4e8538eec7d4c1dd0e189e6cdec5fc90764b2d2b3b5b9cf8703b329ee27"
  end

  on_macos do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.20/pause_0.3.20_darwin_arm64.tar.gz"
      sha256 "701e3b675221960b0920cc4f02225987f74b811d71b236dd22b35f2754ab36ef"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.20/pause_0.3.20_darwin_amd64.tar.gz"
      sha256 "db8471431c35c7cc40ec8dc750e9c8adf9c6d0a0d0d14f73912f28a847aedc1c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.20/pause_0.3.20_linux_arm64.tar.gz"
      sha256 "8810998d477b461180e0f5eb8ae206176f96bda5ba83874785e901c0758a127d"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.20/pause_0.3.20_linux_amd64.tar.gz"
      sha256 "a6de3eb5cba411e572b16b3eb38d4d184322f46161495ff3ee0d4ed9e83b7a16"
    end
  end

  def install
    bin.install "pause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pause version")
  end
end
