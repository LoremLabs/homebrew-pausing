class Pause < Formula
  desc "Chat with other developers while your coding agent works"
  homepage "https://www.paus.ing"
  license "MIT"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.14"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "8f5f0427306f7c78bdf0f51e995226b3791038f8fa276ddc65ecb62c0fb11b44"
    sha256 cellar: :any_skip_relocation, big_sur:       "c237cff469eb6cad13e34c92cce7e67850a775c8e7d69cac334438cd1d1a6d30"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "82fef387c3050daf17a34124539a7bee7981c653ee147d2caa999cdbd679886f"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "fc3413ea08cb5453f54925015686b7c33cea32041356e14e9adcad8949bd48e0"
  end

  on_macos do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.14/pause_0.3.14_darwin_arm64.tar.gz"
      sha256 "a065a7e9bc001c3439f19e6ab767b4c98103dc55c623ed426775e9c205c4264f"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.14/pause_0.3.14_darwin_amd64.tar.gz"
      sha256 "767ebe5ccc657461cd3db2c2f3973b6d47a39be862bee0a9874054815ed7af78"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.14/pause_0.3.14_linux_arm64.tar.gz"
      sha256 "2ec8bba85fc76a97e0cb9003a04a111e21363566e7fcd6a3916b4708bff98ac1"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.14/pause_0.3.14_linux_amd64.tar.gz"
      sha256 "4a291e10da6bfb47c46be13cec8deb45767983cd1b16bdb7ff185677ae960fd2"
    end
  end

  def install
    bin.install "pause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pause version")
  end
end
