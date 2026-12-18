class Pause < Formula
  desc "Chat with other developers while your coding agent works"
  homepage "https://www.paus.ing"
  license "MIT"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.2.8"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "33b1546cb90523f35507b1216683b45d748393a2f1b4f1e5431a322d60e5a60e"
    sha256 cellar: :any_skip_relocation, big_sur:       "975b523f737e5d52e630757735e99b9fa2de151a0af31cb0ae99b975212812c5"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "3fbf1f6ccfb4ade0dee364829ae815d2c546966f8baf8aa174a768d10655d04d"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "7221e45fb076e6e71ff55455c0ba764190848f01a86bf4e56fd3a60588ef9342"
  end

  on_macos do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.2.8/pause_0.2.8_darwin_arm64.tar.gz"
      sha256 "c1d7cc8484433ed636d8f5f0480a670a1d41acd58120129542c0e0b2b1850326"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.2.8/pause_0.2.8_darwin_amd64.tar.gz"
      sha256 "78fc81ac2ac2fc71c2e17518d4db7c2d4f0bca441315c4c8e29e4b45e66921f8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.2.8/pause_0.2.8_linux_arm64.tar.gz"
      sha256 "a5774db63db3a7758415705b2835d13a0ebe2d6f5ccb820f7dc2559857022810"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.2.8/pause_0.2.8_linux_amd64.tar.gz"
      sha256 "3bb9a49568fddff358376aed84375f05e0193321d8d21d27877cd292aac76899"
    end
  end

  def install
    bin.install "pause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pause version")
  end
end
