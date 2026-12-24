class Pause < Formula
  desc "Chat with other developers while your coding agent works"
  homepage "https://www.paus.ing"
  license "MIT"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.15"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "f8e0d2ba294cb65fd7c6ba557e4e30eaccf8cd01bdf275b02046cb4d2d260fdd"
    sha256 cellar: :any_skip_relocation, big_sur:       "e91b51685409317eb88221100e3ef2c722094085595587dd19135b69817d085f"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "1e5f3951f231fbdc371a811c5f9d208bcbb3d0f4c432f948ff4930320423db18"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "31b65c7b0f8b3231e536ae2a717f717b95727fe70255ec8645483292b51fc115"
  end

  on_macos do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.15/pause_0.3.15_darwin_arm64.tar.gz"
      sha256 "5f35ac7d60ae52135d18bd8a3955f58b17e9ee0723c0dd33c1a499a7ef06e6a5"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.15/pause_0.3.15_darwin_amd64.tar.gz"
      sha256 "3aa52e95f868c0297ccd714dae55645a19b16b35dd3955fc19bec52f34a24b20"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.15/pause_0.3.15_linux_arm64.tar.gz"
      sha256 "bac5ea5e829dc14d6e27422e3fd6c2e8569f665bb84d69d34f2becaaba445173"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.15/pause_0.3.15_linux_amd64.tar.gz"
      sha256 "f85cb545a94de46ae5b7ca7a0eec19b77aeb25e629d3048824b43fc3103130fc"
    end
  end

  def install
    bin.install "pause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pause version")
  end
end
