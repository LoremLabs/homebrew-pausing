class Pause < Formula
  desc "Chat with other developers while your coding agent works"
  homepage "https://www.paus.ing"
  license "MIT"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.17"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "4f4ab541bf0d7895c1df6c4e7fb402c799fe78e91b6fcdaaff914d4dbc34886b"
    sha256 cellar: :any_skip_relocation, big_sur:       "91f6a983f980bc28f5206f36721cf9a6b871edf07b4e7fdfd0c0da8b5eae6c08"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "c43bcc26820185808edad3f6d65e3b3dc6d5142a74c0e61f5da6fd13df168c95"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "25c22b94394c85b0dbe5a64eba9f8fe9553011d0518fbacec53f3f127012c67b"
  end

  on_macos do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.17/pause_0.1.17_darwin_arm64.tar.gz"
      sha256 "117b844fbf51e52e303690d69fa25f3afec5e86c29e7c4c329070e1374094715"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.17/pause_0.1.17_darwin_amd64.tar.gz"
      sha256 "212660a2cd823e7a6e8dd889afa633c995b81106525064373037c2b5123da22a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.17/pause_0.1.17_linux_arm64.tar.gz"
      sha256 "6d93e51b5afffcc987e9bbdb5bbdd836d8c913948da62cd45ae3eb235d762da8"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.17/pause_0.1.17_linux_amd64.tar.gz"
      sha256 "ae5d2c946b3d4efc49ba590558393e1478d88fa529fb7d097afa192e1ba7ae74"
    end
  end

  def install
    bin.install "pause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pause version")
  end
end
