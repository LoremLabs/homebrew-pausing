class Pause < Formula
  desc "Chat with other developers while your coding agent works"
  homepage "https://www.paus.ing"
  license "MIT"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.6"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "688c27d690d41ef9d905f7de011e74f0f460641161bbbc4315208bbc05045e1a"
    sha256 cellar: :any_skip_relocation, big_sur:       "4ed2de8ed7b45d9ef0bc32860a98114685a265ad56d8bca24d8221f8a219462b"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "38af1d07c985120bf88968579671bd75e8aa18256984a30f92cece77852e03dc"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "afde02a7fef5b8c72d8990bda7c7035ab37af93ed530ac5b51d9e7332affa89b"
  end

  on_macos do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.6/pause_0.3.6_darwin_arm64.tar.gz"
      sha256 "9452022dc0dc7ae0de36391fe13cabafd0fcb53c4178fb340591a23be87e5fa5"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.6/pause_0.3.6_darwin_amd64.tar.gz"
      sha256 "aa72c0d4a90d688451870531f48b98a98e5299177cd60719d4f97abfc702527e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.6/pause_0.3.6_linux_arm64.tar.gz"
      sha256 "82bc62fa1f5f076445aac47f5a1ef6b4c54eb80d23895a3ca2dfda09c832c412"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.6/pause_0.3.6_linux_amd64.tar.gz"
      sha256 "a3914d7dfba7bcd0d670eb067465e20fe3af2216b1a764f56f9c6a8a800910c5"
    end
  end

  def install
    bin.install "pause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pause version")
  end
end
