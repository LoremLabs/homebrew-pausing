class Pause < Formula
  desc "Chat with other developers while your coding agent works"
  homepage "https://www.paus.ing"
  license "MIT"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.2.1"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "e6319b1d95cdf2e03fb757507d973d6e2abce8295779f6e8bfcd672b272f7ff3"
    sha256 cellar: :any_skip_relocation, big_sur:       "d33efe6f63d2841b0732114251571360b790b1ea70a8349b69545a312b05844d"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "c19da73b34f26c7fb79cc2ba852a44151aa20e4f196387cd6807439d752c2f50"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "1b5fe6d153182d70292a7b7d293d18cff0188f27aa3c5675a90067034a8e912e"
  end

  on_macos do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.2.1/pause_0.2.1_darwin_arm64.tar.gz"
      sha256 "44f32888c0b8184f28bbc9d655980e80217232fddafa280cf93cc645df495d22"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.2.1/pause_0.2.1_darwin_amd64.tar.gz"
      sha256 "eaebb1f0ab35946678339ef9a70c94bae29c0471e813e087f71bb54309f8985d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.2.1/pause_0.2.1_linux_arm64.tar.gz"
      sha256 "6de23f7acdd36e7769c28cab6a62a6f71c8525aa596cb60d9984be8980f2e3e5"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.2.1/pause_0.2.1_linux_amd64.tar.gz"
      sha256 "582f8bfb118391f5d104d0017d789749b8feeb864907fdfa615033ca79ec9c34"
    end
  end

  def install
    bin.install "pause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pause version")
  end
end
