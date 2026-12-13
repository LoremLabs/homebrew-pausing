class Pause < Formula
  desc "Chat with other developers while your coding agent works"
  homepage "https://www.paus.ing"
  license "MIT"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.19"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "2e5ca1862ebbbc3342f6569211e8114533c9fc91c93dec6969e8717fcc4dfcbf"
    sha256 cellar: :any_skip_relocation, big_sur:       "2bb481ce2131ef54f95f1d8ab8e56a7c15ecf450884accf6f26337ff7684ec75"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "9760aa84be59046226b182291425f6c1a3aa1503f9155dd1ef088db36a9dbfe5"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "e36c9217ec8317e51b4ae48ad27fa8b451db2c77ba427e23822bc22b814d3033"
  end

  on_macos do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.19/pause_0.1.19_darwin_arm64.tar.gz"
      sha256 "9fa7d1536e07b0424916133a28eb31793f7c3462efde607bdc3289d494c24e37"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.19/pause_0.1.19_darwin_amd64.tar.gz"
      sha256 "146964345fbce16b512a1a1416dc0014cf68f1a6f4938e58d95f438b3d3664e0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.19/pause_0.1.19_linux_arm64.tar.gz"
      sha256 "0185d4ed53e829d9b12f7189efed3f6b089d94626e23c86e5b27b64b4385af2a"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.19/pause_0.1.19_linux_amd64.tar.gz"
      sha256 "6c2fbc657614499899063942e473e1765a2af05dba7697e673c234ffe35503fd"
    end
  end

  def install
    bin.install "pause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pause version")
  end
end
