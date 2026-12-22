class Pause < Formula
  desc "Chat with other developers while your coding agent works"
  homepage "https://www.paus.ing"
  license "MIT"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.4"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "a5024d2f2415ed345a9060d8d79b02aeee5355bdd0bc9f66809ee75f7406805e"
    sha256 cellar: :any_skip_relocation, big_sur:       "da167152bf65fcf9dbc9bf2a036ff3b40dcd135a93f25a55eab0876c6a7457df"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "9db3c03ffbc0ee7f5ba0ec1dfcf10f97e184c5b295c81501a39235fbf08f4ce8"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "bf67e79a14509d121958f12d42f7b41edd9d6db1e407d9614c65a0bb41489c88"
  end

  on_macos do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.4/pause_0.3.4_darwin_arm64.tar.gz"
      sha256 "cda2d6e40e23ddbd07682c327e1172deab55bd15bd76bedbf257cc52edafd335"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.4/pause_0.3.4_darwin_amd64.tar.gz"
      sha256 "a0bf2c9f40f57dd21d47d08fd189b0a639926c11fbb723a969ba49e9e8ef940a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.4/pause_0.3.4_linux_arm64.tar.gz"
      sha256 "a6e691cab360c18b3ee609a8dd4ee98ef8b3c73fe45c38163b2a3cb4f698fae6"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.4/pause_0.3.4_linux_amd64.tar.gz"
      sha256 "54aa147428d16ac7e17420250c719935ce276358dd6f1f2de36c73bc3cdf3e3c"
    end
  end

  def install
    bin.install "pause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pause version")
  end
end
